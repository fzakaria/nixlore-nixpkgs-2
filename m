From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sat, 08 Jul 2023 21:11:43 +0000
Message-ID: <217428.rc1257359701@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257359701
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -425,18 +425,41 @@ rec {
> [...]
> +       => "'escapeme'"
>    */
>    escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
>  
> +  /* Like escapeShellArg, but doesn't add redundant quotes.
> +
> +     Used to avoid mass rebuilds when replacing e.g. `"cp -r"` with
> +     `escapeShellArgs [ "cp" "-r" ]`.

very bad, this function shouldn't be added. just target staging
