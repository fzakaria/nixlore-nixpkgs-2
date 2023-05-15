From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 13:26:31 +0000
Message-ID: <231940.rc1193835974@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193835974
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -9,6 +9,34 @@ rec {
>    examples = import ./examples.nix { inherit lib; };
>    architectures = import ./architectures.nix { inherit lib; };
>  
> +  /*
> +    Elaborated systems contain functions, which means that they don't satisfy
> +    `==`, for a lack of reflexivity.

```suggestion
    Elaborated systems contain functions, which means that they don't satisfy
    `==` for a lack of reflexivity. (They might *appear* to satisfy `==` reflexivity when the same exact value is compared to itself, because of object identity is used as an "optimization"; compare the value with a reconstruction of itself, e.g. with `v == v // {}`, and one will see reflexivity fail as described.)
```
