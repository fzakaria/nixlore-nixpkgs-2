From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 01 Jan 2021 05:04:29 +0000
Message-ID: <108063.rc550731727@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550731727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -0,0 +1,95 @@
> [...]
> +with pkgs;
> +
> +let
> +
> +  rootPath = "http://localhost:8000/result";
> +
> +  rewriteHeader = ''s|# ([^{]*)\s\{(#([^}]*))}$|# [\1](\2)|g'';
> +  rewriteAdmonitionStart = ''s|::: warning|<h3 class="title">Warning</h3>\n|g'';

I think we use note admonition as well at least, here is a full list:

https://github.com/jgm/pandoc/pull/6922/files#diff-d3c4d5818e408935dae861295b6e9b73434ea63069e7b08d2c06ece876f271a7R198
