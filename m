From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 17:52:38 +0000
Message-ID: <217428.rc1200843664@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200843664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -380,6 +380,11 @@ rec {
>    */
>    escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
>  
> +  escapeShellArg' = arg:
> +    if match "^[-%+./0-9:=@A-Z_a-z]+$" arg != null
> +    then arg
> +    else escapeShellArg arg;

This must get a comment when it is useful
