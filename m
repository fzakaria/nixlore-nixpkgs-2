From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 01:11:36 +0000
Message-ID: <161098.rc876501073@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873613951@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873613951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876501073
X-GitHub-Login: ghost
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

> I'm trying to avoid divergence between the two.

If you can *call* functions defined as part of the `meta.licenses` infrastructure, great, that will definitely avoid divergence.

I think copying-and-pasting code from the `meta.licenses` infrastructure basically guarantees divergence in the future.  Somebody is going to submit a PR against one and not remember to update the other copy.
