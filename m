From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Fri, 26 Aug 2022 10:44:06 +0000
Message-ID: <188306.rc955915074@nixpkgs.nixlore.dev>
In-Reply-To: <188306.patch.5357d2698138@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.patch.5357d2698138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r955915074
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/yarn.lock b/pkgs/development/python-modules/apache-airflow/yarn.lock
> @@ -1390,23 +3770,22 @@ caniuse-api@^3.0.0:
> [...]
> -    ansi-styles "^2.2.1"
> -    escape-string-regexp "^1.0.2"
> -    has-ansi "^2.0.0"
> -    strip-ansi "^3.0.0"
> -    supports-color "^2.0.0"
> +caniuse-lite@^1.0.30001219:
> +  version "1.0.30001312"
> +  resolved "https://registry.yarnpkg.com/caniuse-lite/-/caniuse-lite-1.0.30001312.tgz#e11eba4b87e24d22697dae05455d5aea28550d5f"

I had to make a manual change to get a fully resolved URL (with the sha after the `#`), otherwise I was getting an error `Can't make a request in offline mode` from yarn.  I suspect this dependency comes from an npm lock file rather than yarn, hence the different format, but I don't know much about how this works.  I got the corrected install by manually running `yarn add caniuse-lite@1.0.30001312` and copying it from the generated yarn.lock.

I've kept the old yarn.lock from upstream to make it clear that I've modified it.
