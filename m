From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.logging-effect: fix dependency resolution
Date: Fri, 18 Sep 2020 12:41:12 +0000
Message-ID: <98205.rc490921081@nixpkgs.nixlore.dev>
In-Reply-To: <98205.rc490877183@nixpkgs.nixlore.dev>
References: <98205@nixpkgs.nixlore.dev> <98205.rc490877183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98205#discussion_r490921081
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1360,6 +1360,10 @@ self: super: {
>      extraPrefix = "";
>    });
>  
> +  logging-effect = markUnbroken (super.logging-effect.override {
> +    unliftio-core = super.unliftio-core_0_2_0_1;
> +  });

Not directly but it will help with ZHF and can be backported to 20.09.

Now that I have played with the patch more, I think a better solution is to pin the version to `logging-effect ==1.3.10` because otherwise, it will not work with those other libraries.
