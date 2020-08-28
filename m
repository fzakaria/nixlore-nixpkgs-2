From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 28 Aug 2020 20:44:00 +0000
Message-ID: <95369.rc479525917@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc477572456@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc477572456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r479525917
X-GitHub-Login: ingenieroariel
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

All of them have the same root cause. I just updated it to have the same comment each time so it is not lost on a refactor.
