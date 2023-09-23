From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] web-ext: build with NODE_ENV=production
Date: Sat, 23 Sep 2023 10:15:53 +0000
Message-ID: <256175.rc1334959630@nixpkgs.nixlore.dev>
In-Reply-To: <256175.patch.9106a37f45bf@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev> <256175.patch.9106a37f45bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175#discussion_r1334959630
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/web-ext/default.nix b/pkgs/development/tools/web-ext/default.nix
> @@ -16,6 +16,8 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-KPBKUjCxva11w/E+Qhlx+1vikpCL7Hr9MiKenYHEVSU=";
>  
> +  preBuild = "export NODE_ENV=production";

can you add a comment why this is necessary, this is mainly because there are a lot of `buildNpmPackage` that don't require this
