From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sun, 15 Aug 2021 12:18:37 +0000
Message-ID: <133807.rc689081024@nixpkgs.nixlore.dev>
In-Reply-To: <133807.rc688995097@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.rc688995097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r689081024
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -48,13 +48,19 @@ rec {
> [...]
> -  # YAML has been a strict superset of JSON since 1.2
>    yaml = {}:
>      let jsonSet = json {};
>      in jsonSet // {
>        type = jsonSet.type // {
>          description = "YAML value";
>        };
> +      generate = name: value: pkgs.runCommandNoCC name {

I've altered this although I still don't know exactly what is the difference ¯\_(ツ)_/¯ 

For real I just followed the flow
