From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests: avoid some broken ones, fix some others
Date: Wed, 12 Oct 2022 07:55:53 +0000
Message-ID: <195505.rc993116360@nixpkgs.nixlore.dev>
In-Reply-To: <195505.patch.3371c7f0046c@nixpkgs.nixlore.dev>
References: <195505@nixpkgs.nixlore.dev> <195505.patch.3371c7f0046c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195505#discussion_r993116360
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -2,6 +2,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    name = "systemd-cryptenroll";
>    meta = with pkgs.lib.maintainers; {
>      maintainers = [ ymatsiuk ];
> +    broken = true; # times out after two hours

```suggestion
    broken = true; # times out after two hours, details -> https://github.com/NixOS/nixpkgs/issues/167994
```

Sorry about that, somewhat I thought it would be easier to fix and never considered the option of marking the test as broken. Thanks for picking this up!
