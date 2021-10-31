From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 11:46:33 +0000
Message-ID: <142153.rc739798890@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739798890
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -1,23 +1,43 @@
> [...]
> +# , alembic, sqlalchemy
>  }:
>  
> +let
> +  # Mailman does not support sqlalchemy >= 1.4 https://gitlab.com/mailman/mailman/-/issues/899
> +  pythonOverride = python3.override {
> +    packageOverrides = self: super: {
> +      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

This is unfortunate. I'm not sure what to suggest here though. I will have to defer to someone who might know what's the standard practice for these kinds of problems.
