From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: various changes
Date: Sat, 01 Apr 2023 14:42:50 +0000
Message-ID: <224005.rc1155120053@nixpkgs.nixlore.dev>
In-Reply-To: <224005.patch.f50c28e5e75e@nixpkgs.nixlore.dev>
References: <224005@nixpkgs.nixlore.dev> <224005.patch.f50c28e5e75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224005#discussion_r1155120053
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -127,7 +119,7 @@ let
>              (orig: { passthru = orig.passthru // passthru; })
>          else
>            lib.appendToName "with-plugins" (stdenv.mkDerivation {
> -            inherit (terraform) name meta;
> +            inherit (terraform) pname name meta;

Did you mean `inherit (terraform) pname version meta;`?
