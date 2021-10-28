From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various prefetch-yarn-deps improvements
Date: Thu, 28 Oct 2021 15:59:08 +0000
Message-ID: <143406.rc738537396@nixpkgs.nixlore.dev>
In-Reply-To: <143406.patch.2b35e26fe5c3@nixpkgs.nixlore.dev>
References: <143406@nixpkgs.nixlore.dev> <143406.patch.2b35e26fe5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143406#discussion_r738537396
X-GitHub-Login: SuperSandro2000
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

```suggestion
      .replace(/[@/%:-]/g, '_') // replace @ : - % characters with underscore
```
is that easier to understand? I am not sure.
