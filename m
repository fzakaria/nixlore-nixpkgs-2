From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Thu, 13 Jul 2023 20:10:39 +0000
Message-ID: <225503.rc1263009934@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1261744767@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1261744767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1263009934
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

Ah, so `rungs` is quite important after all. I hastily decided not to patch/wrap `rungs` with Ghostscript because it would increase the closure size of collection-basic, so virtually every scheme.

Ok, so new small task, grep the scripts for `rungs` and see how hard it would be to wrap those only...
