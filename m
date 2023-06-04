From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: init at 0.22.0
Date: Sun, 04 Jun 2023 22:12:46 +0000
Message-ID: <205866.c1575753054@nixpkgs.nixlore.dev>
In-Reply-To: <205866@nixpkgs.nixlore.dev>
References: <205866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205866#issuecomment-1575753054
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't help but notice you have a nice nixos module to run this on your instance, would you want to contribute it to nixpkgs ?

[this](https://git.uninsane.org/colin/nix-files/src/commit/108c1d9d605776461c5bb57a8f23ad41e23fcfad/modules/services/trust-dns.nix) module? i'm open to upstreaming whatever in there makes sense. i'd be hesitant to push the zone file generation code into nixpkgs for a few reasons (*), but perhaps upstreaming the systemd service (after hardening) along with a more literal translation of the options that generate the trust-dns config file, e.g.:

```nix
options.services.trust-dns = {
  enable = ...;
  package = ...;
  settings = submodule {
    freeformType = toml.type;   # toml = pkgs.formats.toml { };
    options = {
      # mention a few of the most common options here.
      # since this is a freeform type the user can put anything they might want in trust-dns's config.toml here whether mentioned or not.
      listen_addrs_ipv4 = ...;
      listen_addrs_ipv6 = ...;
      listen_port = ...;
      log_level = ...;  # enum, default: INFO. would replace the `quiet` flag i use today
      zones = mkOption {
        type = listOf (submodule {
          options = {
            zone = ...;  # string (DNS name)
            zone_type = ...; # enum, default "Primary"
            file = ...; # path to a user-supplied .zone file
          };
        });
      };
    };
  };
};
```

@happysalada would you be happy with something shaped more like the above, at least as a starting point? (*) i don't want to move the zone generation into nixpkgs because i'm not 100% happy with the ergonomics of my own implementation, plus it's a file format shared by things like BIND so would ideally be factored out of the specific service somehow (maybe a `pkgs.formats.zone` someday?).
