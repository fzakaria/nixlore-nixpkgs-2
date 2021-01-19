From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add cgit sub-service
Date: Tue, 19 Jan 2021 08:43:58 +0000
Message-ID: <109915.rc560001860@nixpkgs.nixlore.dev>
In-Reply-To: <109915.patch.90922d4d8e0a@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev> <109915.patch.90922d4d8e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915#discussion_r560001860
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
> @@ -0,0 +1,113 @@
> [...]
> +      '';
> +      type = types.lines;
> +      description = ''
> +        Verbatim contents of the cgit runtime configuration file. Documentation
> +        (with cgitrc example file) is available in "man cgitrc". Or online:
> +        http://git.zx2c4.com/cgit/tree/cgitrc.5.txt
> +      '';
> +    };

This way of configuring services is discouraged (see [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)).  Since the config file has an INI-like format, it should be easy to generate it from Nix expressions.  See also https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules
