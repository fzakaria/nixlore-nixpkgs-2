From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add missing compilation flags
Date: Fri, 16 Dec 2022 09:18:59 +0000
Message-ID: <206149.rc1050527095@nixpkgs.nixlore.dev>
In-Reply-To: <206149.patch.1ee4f9c11e5a@nixpkgs.nixlore.dev>
References: <206149@nixpkgs.nixlore.dev> <206149.patch.1ee4f9c11e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206149#discussion_r1050527095
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -12,12 +12,20 @@ buildGoModule rec {
>      sha256 = "sha256-GAsyI8I+tHFMV/LqwPx2ph+w3zaqKSn9vieVQcuO+y0=";
>    };
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"

Are not these two different flags?

```suggestion
    "-X" "main.version=${version}"
```
