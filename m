From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 18 Aug 2023 23:15:11 +0000
Message-ID: <237439.rc1298917819@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1263022748@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1263022748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1298917819
X-GitHub-Login: infinisil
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

I now added tests for all kinds of errors that could occur.
