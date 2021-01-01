From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 01 Jan 2021 00:41:50 +0000
Message-ID: <108063.rc550712251@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc550710226@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc550710226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550712251
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -0,0 +1,75 @@
> [...]
> +    rewriteHeader
> +    rewriteAdmonition
> +  ];
> +
> +  sedRewritesPost = joinRewrites rewriteAnchors;
> +
> +  sedCmdPre = "${gnused}/bin/sed -r '${sedRewritesPre}'";
> +  cmarkCmd = "${cmark-gfm}/bin/cmark-gfm --unsafe";

If we do not use `--unsafe`, all the raw HTML gets output as:
```
<!-- raw HTML omitted -->
```
Currently, I'm using raw HTML for the admonition and the header ids.
