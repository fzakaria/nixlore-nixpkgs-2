From: "kyoDralliam" <kyoDralliam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.metacoq: create package
Date: Mon, 02 May 2022 12:34:31 +0000
Message-ID: <162639.rc862806320@nixpkgs.nixlore.dev>
In-Reply-To: <162639.rc862739027@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev> <162639.rc862739027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639#discussion_r862806320
X-GitHub-Login: kyoDralliam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +let
> +  repo  = "metacoq";
> +  owner = "MetaCoq";
> +  defaultVersion = with versions; switch coq.coq-version [
> +      { case = "8.11"; out = "1.0-beta2-8.11"; }
> +      { case = "8.12"; out = "1.0-beta2-8.12"; }
> +      # Do not provide 8.13 because it does not compile with equations 1.3 provided by default (only 1.2.3)
> +      # { case = "8.13"; out = "1.0-beta2-8.13"; }

If I remember correctly @CohenCyril argued orally against this solution mentioning that the version for equations wouldn't be preserved/mentioned in the `.vo` artifacts (and would lead to inconsistent build when importing such artifacts in another system)
