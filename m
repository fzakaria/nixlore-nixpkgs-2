From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 20:26:13 +0000
Message-ID: <237439.rc1263022748@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263022748
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/default.nix b/pkgs/test/named-hierarchy/default.nix
> @@ -0,0 +1,184 @@
> [...]
> +  semanticResult =
> +    if semanticErrors == [] then
> +      builtins.trace "Semantic evaluation checks for pkgs/by-name successfull" null
> +    else
> +      throw ''
> +        Semantic evaluation checks for pkgs/by-name failed:
> +        ${lib.concatStrings semanticErrors}'';
> +

That's a lot of untested code up to this point. How do we know that this tests what it's supposed to test? - Does it really catch mistakes?

I'd recommend to factor these functions out and give them tests.

Also, or alternatively, you could use [testBuildFailure](https://nixos.org/manual/nixpkgs/stable/#tester-testBuildFailure) to test the end result of the derivation below, if you make the `baseDirectory` a parameter, and then feed it some bad inputs that way.
