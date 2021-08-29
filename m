From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Sun, 29 Aug 2021 22:56:53 +0000
Message-ID: <136100.rc698083070@nixpkgs.nixlore.dev>
In-Reply-To: <136100@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#discussion_r698083070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/sphinx.sh b/pkgs/build-support/setup-hooks/sphinx.sh
> @@ -0,0 +1,93 @@
> [...]
> +    runHook preInstallSphinx
> +
> +    for o in $outputs ; do
> +        format=$(_resolveSphinxFormat "${o}")
> +        [[ -n "${format}" ]] || continue
> +
> +        case "$o" in
> +        (pdf)

How much do we care about pdf if we can have html?
