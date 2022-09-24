From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 24 Sep 2022 12:23:31 +0000
Message-ID: <191171.rc979236201@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r979236201
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -119,8 +119,22 @@ rec {
> [...]
> -    , # Function applied to each definition that should return true if
> -      # its type-correct, false otherwise.
> +    , # DO NOT USE WITHOUT KNOWING WHAT YOU ARE DOING
> +      # Function applied to each definition that must return false when a definition
> +      # does not match the type. It should not check more than the root of the value,
> +      # because evaluating contained reduces laziness, leading to unnecessary
> +      # infinite recursions in the module system.
> +      # Further checks of contained values should be performed by throwing in

```suggestion
      # Further checks of nested values should be performed by throwing in
```

... to keep consistency. I'm not religious about if you say nested or contained, just choose one - with with technical terms we should try to be unambiguous whether we mean the same thing by using the same words.
