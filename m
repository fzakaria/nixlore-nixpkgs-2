From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 10:54:19 +0000
Message-ID: <139174.rc720148780@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r720148780
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,176 @@
> [...]
> +      description = "Lemmy configuration";
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.lemmy.settings = mapAttrs (name: mkDefault) {
> +      database.user = "lemmy";

I don't think this works as you expect when setting nested attribute values... you should change a value or two to ensure this works as you expect it to. Take a look at [this](https://github.com/NixOS/nixpkgs/blob/ee90403e147b181300dffca5b0afa405e14f1945/nixos/modules/services/mail/davmail.nix#L61) as an example.
