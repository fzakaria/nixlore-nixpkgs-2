From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Fri, 11 Mar 2022 08:32:13 +0000
Message-ID: <161801.rc824492020@nixpkgs.nixlore.dev>
In-Reply-To: <161801.patch.6e859afe3487@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev> <161801.patch.6e859afe3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r824492020
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -59,14 +59,9 @@ let
> [...]
> -          repo   = "ruby";
> -          rev    = tag;
> -          sha256 = sha256.git;
> -        } else fetchurl {
> +        src = fetchurl {
>            url = "https://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";
> -          sha256 = sha256.src;
> +          sha256 = sha256;

Minor nitpick.

```suggestion
          inherit sha256;
```
