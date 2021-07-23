From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Fri, 23 Jul 2021 09:39:39 +0000
Message-ID: <131205.rc675433595@nixpkgs.nixlore.dev>
In-Reply-To: <131205.patch.b96101a35f5c@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev> <131205.patch.b96101a35f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#discussion_r675433595
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -162,13 +162,24 @@ rec {
> [...]
> +                let
> +                  optionName = showOption prefix;
> +                in
> +                  if optionName == ""
> +                    then throw ''
> +                      ${baseMsg}
> +
> +                      It seems as you're trying to declare an option by placing it into `config' rather than `options'!

It seems (that|like|as if) you're
