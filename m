From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 14 Jun 2021 02:01:09 +0000
Message-ID: <106862.c860318681@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-860318681
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work!

I added `mkIf config.services.bind.enable` to make it conditional on whether bind is enabled:

```nix
{
  # Module that fixes LetsEncrypt renewals failing in a startup race with `bind`.
  # From: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-860192745
  acmeBindRaceFixModule = { config, lib, ... }: lib.mkIf config.services.bind.enable {
    systemd.services =
      let
        dependency = [ "bind.service" ];
      in
        lib.mapAttrs'
          (name: _: lib.nameValuePair "acme-${name}" {
            requires = dependency;
            after = dependency;
          })
          config.security.acme.certs;
  };
```

and then using it:

```nix
{
  imports = [
    acmeBindRaceFixModule
  ];
}
```

The race and errors are gone that way.

@m1cr0man Should we just do that by default in the ACME modules, for all name server modules in nixpkgs?
