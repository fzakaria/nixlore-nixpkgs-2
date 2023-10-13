From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: make update script robust against if no channels exist
Date: Fri, 13 Oct 2023 23:34:08 +0000
Message-ID: <260964.rc1358957903@nixpkgs.nixlore.dev>
In-Reply-To: <260964.patch.618d0459eb8d@nixpkgs.nixlore.dev>
References: <260964@nixpkgs.nixlore.dev> <260964.patch.618d0459eb8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260964#discussion_r1358957903
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
> @@ -31,7 +31,8 @@ def download_channels():
>      return {
>          channel["@name"]: channel
>          for product in products
> -        for channel in one_or_more(product["channel"])
> +        if "channel" in product
> +            for channel in one_or_more(product["channel"])

```suggestion
        if "channel" in product
        for channel in one_or_more(product["channel"])
```
