From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Tue, 02 May 2023 13:23:08 +0000
Message-ID: <227914.rc1182541677@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.c5432d1f9649@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.c5432d1f9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1182541677
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, newScope
> +, stdenv
> +}:
> +
> +lib.makeScope newScope (self: with self; {
> +  callPackage = self.callPackage;

this should be in a let

```nix
let
  inherit (self) callPackage;
in
```
or just removed since there's already a with self.

(personally i would remove the with self to make everything explicit)
