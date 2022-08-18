From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Thu, 18 Aug 2022 22:43:46 +0000
Message-ID: <187147.rc949659518@nixpkgs.nixlore.dev>
In-Reply-To: <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r949659518
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,82 @@
> [...]
> +        Set the Access-Control-Allow-Origin header in the HTTP response,
> +        used for direct (non-proxy) JavaScript-based access from browsers.
> +        `null` to allow access from all sites.
> +      '';
> +    };
> +
> +    configuration = mkOption {
> +      type = types.str;

```suggestion
      type = types.lines;
```
to allow merging. better yet: use one of the `pkgs.formats` for an RFC 42 settings option if applicable (configuration looks a bit like ini?)
