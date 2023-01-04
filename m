From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 17:33:02 +0000
Message-ID: <208227.rc1061729263@nixpkgs.nixlore.dev>
In-Reply-To: <208227.patch.e44066260435@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.patch.e44066260435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061729263
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -886,6 +897,16 @@ rec {
> [...]
> +    # A recursively defined type that doesn't trigger infinite recursions.
> +    recursive = tf: let
> +      base = tf (mkOptionType { name = "itself"; description = "itself"; descriptionClass = "noun"; });
> +      type = tf type // {
> +        description = "recursive type of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") base}";
> +        descriptionClass = "composite";
> +        inherit (base) getSubOptions getSubModules substSubModules;
> +      };

How does this interact with type merging? It probably doesn't work at all like this, but if type merging worked with the manually recursive types from before we should not break that
