From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 05 May 2021 16:57:54 +0000
Message-ID: <104712.rc626741538@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r626741538
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      meta = with lib; {
> +        description = "A collection of wordlists useful for security testing";
> +        maintainers = with maintainers; [ pamplemousse ];
> +      };
> +    };
> +in {
> +  pkgs = scopedWordlists;

Sorry for pro-longing this PR, but once it gets merged, then I would like avoid breaking people who use it if we decide to pivot.

I think this would create paths like `security-wordlists.pkgs.wfuzz`. Wouldn't it we want a scope more like `security-wordlists.wfuzz`... I guess if we have more abstractions at the `security-wordlists` package set level then maybe it would warrant another attr (e.g. `security-wordlists.all`, etc).

Other thing, is that maybe we should call it `lists` instead of `pkgs`? `pkgs` sound more like binaries/libraries. At least in my head.

I don't feel super strong about this, just want to make sure it's what we would like moving forward and "written into stone"
