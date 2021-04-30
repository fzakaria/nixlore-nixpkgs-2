From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-vault: add wrapper and simple install check
Date: Fri, 30 Apr 2021 07:47:27 +0000
Message-ID: <121155.rc623683062@nixpkgs.nixlore.dev>
In-Reply-To: <121155.rc623505859@nixpkgs.nixlore.dev>
References: <121155@nixpkgs.nixlore.dev> <121155.rc623505859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121155#discussion_r623683062
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
> @@ -32,6 +39,12 @@ buildGoModule rec {
>      -X main.Version=v${version}
>    '';
>  
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''

@SuperSandro2000 this only applies to tests that take a long time to run. The idea is that for integration tests a second derivation is created that runs it, and doesn't block for the main derivation to build and produce an output. Here is should only add a few milliseconds so it's not worth the overhead of another derivation.

@ymatsiuk search for `passthru.tests` in the code base. It looks like most of them are using NixOS tests.
