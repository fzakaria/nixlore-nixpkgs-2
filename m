From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sat, 09 Jan 2021 14:47:51 +0000
Message-ID: <106599.rc554435097@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc550907716@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc550907716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r554435097
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/nacl/default.nix b/pkgs/development/gnuradio-modules/nacl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "2017-04-10";
> +  src = fetchFromGitHub {
> +    owner = "stwunsch";
> +    repo = "gr-nacl";
> +    rev = "15276bb0fcabf5fe4de4e58df3d579b5be0e9765";
> +    sha256 = "018np0qlk61l7mlv3xxx5cj1rax8f1vqrsrch3higsl25yydbv7v";
> +  };
> +  disabled = ["3.8"];

You mean that this will be used inside packages' expressions:

```nix
  disabledIf = isGR3_8 or isGR3_9;
```

? It feels a bit better but I don't see how it is less complex..
