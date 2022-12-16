From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add missing compilation flags
Date: Fri, 16 Dec 2022 11:41:27 +0000
Message-ID: <206149.rc1050658635@nixpkgs.nixlore.dev>
In-Reply-To: <206149.rc1050527095@nixpkgs.nixlore.dev>
References: <206149@nixpkgs.nixlore.dev> <206149.rc1050527095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206149#discussion_r1050658635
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

The question is whether it works if you run it in shell.

The `stdenv.mkDerivation` does not really support lists by default so currently, it will end up being run like `go install "-ldflags=-s -w -X main.version=x.y.z -X main.channel=foo"`:

https://github.com/NixOS/nixpkgs/blob/fbcb61bd7eb19914cbd88789c3586a63ff46b72b/pkgs/build-support/go/module.nix#L211

But in the future, when we switch to structured attributes, it would be good if arguments would be properly split.
