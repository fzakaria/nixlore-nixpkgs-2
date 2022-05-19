From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 07:57:17 +0000
Message-ID: <161098.rc876730987@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873613951@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873613951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876730987
X-GitHub-Login: aforemny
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

@risicle I see. I am not set on changing this into something simpler. We can also leave it as is, as functionality is equivalent.

_That being said, I personally lean towards the reasoning that @a-m-joseph presented._
