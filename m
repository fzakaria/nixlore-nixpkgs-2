From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: add override for celery and sentry-sdk, remove constraint of sarge
Date: Tue, 21 Dec 2021 19:37:55 +0000
Message-ID: <151577.rc773396441@nixpkgs.nixlore.dev>
In-Reply-To: <151577.patch.90a0ce221d51@nixpkgs.nixlore.dev>
References: <151577@nixpkgs.nixlore.dev> <151577.patch.90a0ce221d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151577#discussion_r773396441
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -122,6 +122,45 @@ let
> [...]
> +          self: super: {
> +            celery = super.celery.overrideAttrs (oldAttrs: rec {
> +              version = "5.0.0";
> +              src = oldAttrs.src.override {
> +                inherit version;
> +                sha256 = "sha256-MTkw/d3nA9jjcCmjBL+RQpzRGu72PFfebayp2Vjh8lU=";
> +              };
> +              doCheck = false;

Add `pythonImportsCheck` as substitute?
