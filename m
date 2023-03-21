From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 17:33:03 +0000
Message-ID: <222142.rc1143772831@nixpkgs.nixlore.dev>
In-Reply-To: <222142.rc1143064432@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.rc1143064432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143772831
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -293,6 +293,9 @@ in (buildEnv {
>    # caches for it.
>    ''
>      if [[ -e "$out/bin/mtxrun" ]]; then

I suppose `pname = "context" && tlType = "bin"` would be the 'correct' test. This would detect if the `mtxrun` symlink is missing. (In an ideal world, this should be a hook provided by the `context` package, but that would be quite a waste of code for just one package.)

(PS: this is all academic discussion, because texlive is almost impossible to customize beyond `texlive.override` anyway.)
