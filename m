From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Wed, 26 Aug 2020 20:33:55 +0000
Message-ID: <95369.rc477572456@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r477572456
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1414,6 +1414,42 @@ self: super: {
> [...]
> +  insert-ordered-containers = super.insert-ordered-containers.override {
> +    optics-core = self.optics-core_0_3_0_1;
> +    optics-extra = self.optics-extra_0_3;
> +  };
> +
> +  # Tests depend on HTF and it is broken, 2020-08-23
> +  list-t = dontCheck super.list-t;
> +  superbuffer = dontCheck (doJailbreak super.superbuffer);

Do you have a comment as to why wee need a jailbreak here?
