From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Sun, 13 Jun 2021 13:21:09 +0000
Message-ID: <125973.rc650526048@nixpkgs.nixlore.dev>
In-Reply-To: <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r650526048
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -87,10 +90,101 @@ rec {
> [...]
> -      inherit pos;
> +      inherit pos; # for better debugging
>      };
>  
> +  # Generate convenience wrappers for running the test driver
> +  # has vlans, vms and test script defaulted through env variables
> +  # also instantiates test script with nodes, if it's a function (contract)
> +  mkDriver = {

`mkTestDriver` and `mkDriver` are somehow not the most self-describing names.

i think the `mkTestDriver` attribute could just be `pythonTestDriver` or so (because it's just the naked python script wrapped with some generic runtime env info).
`mkDriver` could be `setupDriverForTest` or something like that (because we're taking the script and basically add all the needed parameters that are finally test-specific).
