From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Mon, 12 Sep 2022 08:23:57 +0000
Message-ID: <188306.rc968123765@nixpkgs.nixlore.dev>
In-Reply-To: <188306.rc967532462@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.rc967532462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r968123765
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -58,20 +65,27 @@
> [...]
>  , werkzeug
>  , pytestCheckHook
>  , freezegun
>  , mkYarnPackage
> +, writeScript
> +
> +# Extra airflow providers to enable
> +, enabledProviders ? []

Well, I'm not sure where we go with this.  We certainly can't enable all the providers, and Airflow is not that useful to many people without some enabled.  I guess @mweinelt's suggestion to move this out of the package tree and make it standalone would resolve the issue for nixpkgs, in our use-case we'd just have to bring it back in via an overlay using `toPythonModule`.
