From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shiori: add web root option
Date: Mon, 16 Oct 2023 15:40:16 +0000
Message-ID: <260346.rc1360876945@nixpkgs.nixlore.dev>
In-Reply-To: <260346.patch.8da856302cf6@nixpkgs.nixlore.dev>
References: <260346@nixpkgs.nixlore.dev> <260346.patch.8da856302cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260346#discussion_r1360876945
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -29,6 +29,12 @@ in {
>          default = 8080;
>          description = lib.mdDoc "The port of the Shiori web application";
>        };
> +
> +      webRoot = mkOption {
> +        type = types.str;
> +        default = "/";

I think this is one of the cases where an example would be useful. It's not always clear whether a trailing slash is required, optional or breaking. (also, I'm just guessing that it works without trailing slash, hopefully it does?)

```suggestion
        default = "/";
        example = "/shiori";
```
