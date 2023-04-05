From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Wed, 05 Apr 2023 19:32:01 +0000
Message-ID: <197547.rc1158932358@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1158932358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -342,28 +343,52 @@ rec {
>        };
>  
>        result = withWarnings {
> +        _type = "configuration";

```suggestion
        _type = if specialArgs ? class then "${specialArgs.class}-evaluation" else "module-evaluation";
```

Or something along those lines, to be able to distinguish between the different evaluation results, maybe don't even set a type if there's no class.
