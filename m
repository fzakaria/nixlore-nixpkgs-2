From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various prefetch-yarn-deps improvements
Date: Thu, 28 Oct 2021 16:01:51 +0000
Message-ID: <143406.rc738539684@nixpkgs.nixlore.dev>
In-Reply-To: <143406.rc738537396@nixpkgs.nixlore.dev>
References: <143406@nixpkgs.nixlore.dev> <143406.rc738537396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143406#discussion_r738539684
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -18,6 +18,20 @@ const exec = async (...args) => {
> [...]
> +  const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
> +
> +  if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
> +    return path.basename(url)
> +  } else {
> +    return url
> +      .replace(/https:\/\/(.)*(.com)\//g, '') // prevents having long directory names
> +      .replace(/[@/%:-]/g, '_') // replace @ and : and - and % characters with underscore

I don't think that makes any difference. Anyone who reads this code will be able to understand both versions.
