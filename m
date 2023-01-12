From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow overriding common.nix
Date: Thu, 12 Jan 2023 20:11:43 +0000
Message-ID: <210325.rc1068603052@nixpkgs.nixlore.dev>
In-Reply-To: <210325.rc1068593824@nixpkgs.nixlore.dev>
References: <210325@nixpkgs.nixlore.dev> <210325.rc1068593824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325#discussion_r1068603052
X-GitHub-Login: Artturin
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


> How did you get github to display a nice pretty diff like that?

made the edits on my pc and then did
\`\`\`patch
(output of git diff)
\`\`\`
