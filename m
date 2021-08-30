From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Mon, 30 Aug 2021 23:15:16 +0000
Message-ID: <136100.rc698869245@nixpkgs.nixlore.dev>
In-Reply-To: <136100.rc698083070@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev> <136100.rc698083070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#discussion_r698869245
X-GitHub-Login: KAction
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

I don't know. I personally only care about singlehtml. Well, if one day sphinx finally get singletext output, I will stop caring about singlehtml either. It proves nothing, though.
