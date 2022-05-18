From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Wed, 18 May 2022 21:05:12 +0000
Message-ID: <161098.rc876378109@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873613951@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873613951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876378109
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/source-types.nix b/lib/source-types.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  mkSourceType = sourceTypeDeclaration: let
> +    applyDefaults = sourceType: defaultSourceType // sourceType;
> +  in lib.pipe sourceTypeDeclaration [
> +    applyDefaults
> +  ];
> +in mkSourceType tset) {

This is a perfect example of where I said

> This is heavily based on patterns used by the meta.licenses infrastructure, so may appear overengineered for its initial level of use. I felt it was more important to follow existing patterns than go for simplicity and risk the two features evolving differently.

I'm trying to avoid divergence between the two.
