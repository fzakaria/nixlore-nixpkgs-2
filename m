From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Thu, 13 Jan 2022 20:13:11 +0000
Message-ID: <153377.c1012480369@nixpkgs.nixlore.dev>
In-Reply-To: <153377@nixpkgs.nixlore.dev>
References: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377#issuecomment-1012480369
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Thanks a lot for putting together a fix! 
I'm happy to test.
Could you confirm I understood the instructions correctly?

1) integrate the code from the above PR into my nixpkgs tree.
2) put the following into my nixos config:
``` nix
system.replaceRuntimeDependencies = [
  ({ original = pkgs.mesa; replacement = (import /srv/nixpkgs-mesa { }).pkgs.mesa; })
  ({ original = pkgs.mesa.drivers; replacement = (import /srv/nixpkgs-mesa { }).pkgs.mesa.drivers; })
];
```
3) replace ``/srv/nixpkgs-mesa`` with the path to my nixpkgs tree.
4) run ``nixos-rebuild test``

Did I get that right?
