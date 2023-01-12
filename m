From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow overriding common.nix
Date: Thu, 12 Jan 2023 21:01:52 +0000
Message-ID: <210325.rc1068649512@nixpkgs.nixlore.dev>
In-Reply-To: <210325.rc1068593824@nixpkgs.nixlore.dev>
References: <210325@nixpkgs.nixlore.dev> <210325.rc1068593824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325#discussion_r1068649512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -14,16 +14,19 @@ let
> [...]
>  in
>  
> -callPackage ./common.nix { inherit stdenv; } {
> -    pname = "glibc" + lib.optionalString withGd "-gd";
> +(lib.makeOverridable (callPackage ./common.nix { inherit stdenv; }) {
> +  inherit withLinuxHeaders withGd;
> +  pname = "glibc" + lib.optionalString withGd "-gd";
> +}).overrideAttrs(previousAttrs: {

>  \`\`\`patch

Ah, that is the trick I was looking for.  Thank you!  I'm writing a TUI github client (since I have abandoned any hope of nixpkgs leaving github) and this is really useful.
