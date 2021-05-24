From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Mon, 24 May 2021 10:38:12 +0000
Message-ID: <124237.c846952274@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#issuecomment-846952274
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this patch fixes the regression for me, but it was surprisingly hard to apply because I couldn't even build the new system configuration due to the missing missing sandbox paths:
```
error: builder for '/nix/store/x597a9iv3whxjgnd22bdnxg9v086hsrn-system-path.drv' failed with exit code 1;
       last 10 log lines:
       > collision between `/nix/store/vf8jmvirx4pxcfbhmkybgl45na0qnp93-net-tools-2.10/bin/dnsdomainname' and `/nix/store/avpn5iffccz50syqxs7yyjawzjlfgcq2-inetutils-1.9.4/bin/dnsdomainname'
       > collision between `/nix/store/vf8jmvirx4pxcfbhmkybgl45na0qnp93-net-tools-2.10/bin/ifconfig' and `/nix/store/avpn5iffccz50syqxs7yyjawzjlfgcq2-inetutils-1.9.4/bin/ifconfig'
       > collision between `/nix/store/vf8jmvirx4pxcfbhmkybgl45na0qnp93-net-tools-2.10/bin/hostname' and `/nix/store/avpn5iffccz50syqxs7yyjawzjlfgcq2-inetutils-1.9.4/bin/hostname'
       > collision between `/nix/store/vf8jmvirx4pxcfbhmkybgl45na0qnp93-net-tools-2.10/share/man/man1/hostname.1.gz' and `/nix/store/avpn5iffccz50syqxs7yyjawzjlfgcq2-inetutils-1.9.4/share/man/man1/hostname.1.gz'
       > collision between `/nix/store/vf8jmvirx4pxcfbhmkybgl45na0qnp93-net-tools-2.10/share/man/man1/dnsdomainname.1.gz' and `/nix/store/avpn5iffccz50syqxs7yyjawzjlfgcq2-inetutils-1.9.4/share/man/man1/dnsdomainname.1.gz'
       > created 20041 symlinks in user environment
       > Warning: Schema ?org.gnome.crypto.cache? has path ?/desktop/gnome/crypto/cache/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
       > Warning: Schema ?org.gnome.seahorse? has path ?/apps/seahorse/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
       > Warning: Schema ?org.gnome.seahorse.manager? has path ?/apps/seahorse/listing/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
       > install-info: Cannot allocate memory for gzip -d
       For full logs, run 'nix log /nix/store/x597a9iv3whxjgnd22bdnxg9v086hsrn-system-path.drv'.
```

As a workaround, I had to manually remove the `sandbox-paths =` option from `/etc/nix/nix.conf` first.
