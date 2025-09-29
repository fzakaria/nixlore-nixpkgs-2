From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BIND "dnssec-policy default" is a footgun with default NixOS settings
Date: Mon, 29 Sep 2025 17:37:45 +0000
Message-ID: <204391.c3348199076@nixpkgs.nixlore.dev>
In-Reply-To: <204391@nixpkgs.nixlore.dev>
References: <204391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204391#issuecomment-3348199076
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this on a server with impermanence. I did not have to change `services.bind.directory` to secure my DNSSEC keys.

What I've done was:
1. Add this snippet to save the keys:
```nix
systemd.services.bind.serviceConfig.ReadWritePaths = [ "/etc/nixos/secrets/bind" ];
services.bind.extraOptions = ''
  key-directory "/etc/nixos/secrets/bind"; # separate mount point that is persistent
'';
```
2. Make the zone-file's *directory* writable to BIND (thus cannot live in /nix/store).
```nix
services.bind.zones."example.com".file = "/var/lib/bind/example.com.zone"; # subdir that's persistent

systemd.services.bind.serviceConfig.ReadWritePaths = [ "/var/lib/bind" ];
systemd.services."bind-install-zone-example.com" = req {
  requiredBy = [ "bind.server" ];
  before = requiredBy;

  path = [ pkgs.bind pkgs.diffutils ];

  serviceConfig = {
    Type = "oneshot";
    # this allows the script to be expanded to include runtime data into the zonefile too
    ExecStart = pkgs.writeShellScript "bind-install-zone" ''
      $generate $zone > "$new_zone_file"

      if systemctl is-active bind.service; then
        rndc -k /etc/bind/rndc.key freeze $zone
        thaw-zone() {
          rndc -k /etc/bind/rndc.key thaw $zone
        }
        trap thaw-zone EXIT
      fi

      if [ -s $cur_zone_file ]; then
        regex='^\(\s*\)\([0-9]\+\)\(\s*;\s*serial\s*\)$'

        serial="$(sed -n "s/$regex/\\2/ p" "$cur_zone_file")"
        sed -i "s/$regex/\\1$serial\\3/" "$new_zone_file"

        if diff -u "$cur_zone_file" "$new_zone_file"; then
          rm -f "$new_zone_file"
          exit
        fi

        serial=$((serial + 1))
        sed -i "s/$regex/\\1$serial\\3/" "$out.new"
      fi

      chown named:named "$new_zone_file"
      chmod 644 "$new_zone_file"
      mv "$new_zone_file" "$old_zone_file"
      # the previously registered EXIT trap takes care of forcing BIND to reload *iff* it's running
    ''
  };
};
```

This allows BIND to store both the `.signed` zone as well as the `.jnl` and `.signed.jnl` journal side files in the same directory.

The base `.jnl` journal is configurable and could be stored in a different directory if so desired with the [journal] option. But the `.signed` suffix is hard coded in BIND's source code as simple string concatenation, so that can't be improved (yet).

Additionally it appears that BIND checks the modification time of the zone file when it's instructed to reload it. So a simple symlink into the store from a writable directory isn't good enough either, as file modification times in the store never move forward.

3. Enable DNSSEC for the zone
```nix
systemd.services."bind-install-zone-example.com".extraConfig = ''
  inline-signing yes;
  dnssec-policy "default";
'';
```

I have not yet figured out how to cause the zone to be rebuilt if one of the *dynamic* data sources of data changes. E.g. I'm generating:
1. TLSA records from ACME certs
2. DKIM records from rspamd in [nixos-mailserver]
3. SSHFP records from `/etc/**/ssh_host_*_key.pub`

Except for a DDNS subzone everything else is generated from my nix config repo, so statically, and can be dealt with by `restartTriggers`.

I've also noticed that the DNSSEC root keys (necessary when operating as a recursive resolver) are stored in `services.bind.directory`. This is potentially problematic for servers that live longer than the current root key included in BIND's distribution. As it can't retain the root keyset it obtains via the regular update path that way.

Also interestingly: the one thing it *does* store in `/etc/bind/` by default is `rndc.key`. That's the one and only thing that I'm a hundred percent sure about would be *better* to not persist too long. The only purpose of that key (in a single machine setup) is to communicate between the `rndc` CLI tool and the server process itself. Regenerating that on every reboot isn't just not a problem, it avoids all security issues from key leakage which is why we've invented key rotation in the first place...

[journal]: https://bind9.readthedocs.io/en/latest/reference.html#namedconf-statement-journal
[nixos-mailserver]: https://nixos-mailserver.readthedocs.io/
