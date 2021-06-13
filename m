From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Sun, 13 Jun 2021 11:07:14 +0000
Message-ID: <106862.c860192745@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-860192745
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You would need to add the dependencies to each renewal service instead.
> 
> Do you know what's the best way (nix expression) to do that programmatically?

Sorry - I thought I had replied already!

Yeah you can do this quite easily with a bit of mapping. Put this in a file e.g. `acme-dns-fix.nix` and add it to the imports in configuration.nix:

```nix
{ config, lib, ... }:
{
  systemd.services = let
    dependency = ["bind.service"];
  in lib.mapAttrs' (name: _: lib.nameValuePair "acme-${name}" {
    requires = dependency;
    after = dependency;
  }) config.security.acme.certs;
}
```
