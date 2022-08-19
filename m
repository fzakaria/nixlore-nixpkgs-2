From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 00:13:57 +0000
Message-ID: <181171.rc949696213@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949696213
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -221,7 +221,7 @@ let
>  
>        postFixup = ''
>          for script in "$out"/bin/*; do
> -          wrapProgram "$script" --prefix PATH : "${runtimePath}"
> +          wrapProgram "$script" --suffix PATH : "${runtimePath}"

I don't think we should change this. It seems like `runtimePath` _may_ include xdg-utils (I can't tell because it's populated by a function argument, `runtimeInputs`), but we shouldn't be suffixing any other dependencies.
