From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sat, 15 Jul 2023 18:05:19 +0000
Message-ID: <225503.rc1264520815@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1261744767@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1261744767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1264520815
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
> @@ -39789,15 +41164,56 @@ texlive-scripts = {
> [...]
> +  "fmtutil-sys"
> +  "fmtutil-user"
> +  "man"
> +  "mktexfmt"
> +  "mktexmf"
> +  "mktexpk"
> +  "mktextfm"
> +  "rungs"

It turns out that tex4ht is the only other user of `rungs`. I decided to add Ghostscript when the package dvipdfmx is present, but ignored tex4ht since it's not a core dependency (an entirely subjective statement!).
