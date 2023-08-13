From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mailmanPackages: update
Date: Sun, 13 Aug 2023 20:51:15 +0000
Message-ID: <248713.rc1292854052@nixpkgs.nixlore.dev>
In-Reply-To: <248713.patch.f8a17e4200d3@nixpkgs.nixlore.dev>
References: <248713@nixpkgs.nixlore.dev> <248713.patch.f8a17e4200d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248713#discussion_r1292854052
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
> @@ -1,19 +1,12 @@
> [...]
> -        sha256 = "fb23f6c71107c37fd667cb4ea363ddeb936b348bbd6449278eb92c189699f543";
> -      };
> -    });
> -  };
> +  packageOverrides = lib.composeExtensions
> +    (self: super: {
> +      # does not find tests
> +      alembic = super.alembic.overridePythonAttrs (oldAttrs: {

this is no longer necessary
