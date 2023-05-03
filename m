From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] setuptools-scm: add setup hook for version and sources inclusion
Date: Wed, 03 May 2023 09:09:41 +0000
Message-ID: <229460.rc1183428923@nixpkgs.nixlore.dev>
In-Reply-To: <229460@nixpkgs.nixlore.dev>
References: <229460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229460#discussion_r1183428923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/setup-hook.sh b/pkgs/development/python-modules/setuptools-scm/setup-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +# We generate a MANIFEST.in automatically that includes all tracked files to
> +# emulate this behavior of setuptools-scm.
> +include-tracked-files-hook() {
> +    if [ -z "$dontIncludeTrackedFiles" ]; then
> +        echo Including all tracked files automatically
> +        old_manifest="$(cat MANIFEST.in 2>/dev/null || true)"
> +        echo 'global-include **' > MANIFEST.in
> +        echo "$old_manifest" >> MANIFEST.in

I think we should use a condition here to not rely on bash not properly failing.
