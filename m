From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-minimock: include version in build flags
Date: Fri, 22 Jan 2021 09:40:56 +0000
Message-ID: <110427.rc562507146@nixpkgs.nixlore.dev>
In-Reply-To: <110427.patch.723e9102c956@nixpkgs.nixlore.dev>
References: <110427@nixpkgs.nixlore.dev> <110427.patch.723e9102c956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110427#discussion_r562507146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-minimock/default.nix b/pkgs/development/tools/go-minimock/default.nix
> @@ -11,6 +11,10 @@ buildGoModule rec {
>      sha256 = "0r0krbwvx5w1z0yv2qqi92irbsfhkvwvaigy350cvcz9gmcppj4h";
>    };
>  
> +  buildFlagsArray = [
> +    "-ldflags=-X main.version=${version}"

```suggestion
    "-ldflags=-s -w -X main.version=${version}"
```
