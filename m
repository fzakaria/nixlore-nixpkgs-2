From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various prefetch-yarn-deps improvements
Date: Thu, 28 Oct 2021 17:20:49 +0000
Message-ID: <143406.rc738601100@nixpkgs.nixlore.dev>
In-Reply-To: <143406.patch.2b35e26fe5c3@nixpkgs.nixlore.dev>
References: <143406@nixpkgs.nixlore.dev> <143406.patch.2b35e26fe5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143406#discussion_r738601100
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -61,19 +75,18 @@ const downloadGit = async (fileName, url, rev) => {
> [...]
>  		return downloadFileHttps(fileName, url, hash)
> +	} else if (url.startsWith('git:')) {
> +		return downloadGit(fileName, url.replace(/^git\+/, ''), hash)
>  	} else if (url.startsWith('git+')) {
> -		const fileName = path.basename(url)
>  		return downloadGit(fileName, url.replace(/^git\+/, ''), hash)
> +	} else if (url.startsWith('file:')) {
> +		console.warn('unsupported file:path, ignoring')

instead of file:path, perhaps just show the actual url, so that the end user has information about which path actually failed
