From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: handle codeload.github.com uris in IFD mode
Date: Wed, 06 Oct 2021 11:29:02 +0000
Message-ID: <136922.rc723147783@nixpkgs.nixlore.dev>
In-Reply-To: <136922.rc723137491@nixpkgs.nixlore.dev>
References: <136922@nixpkgs.nixlore.dev> <136922.rc723137491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136922#discussion_r723147783
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -76,9 +76,14 @@ function fetchLockedDep(builtinFetchGit) {
> [...]
>      }
>  
> -    const [url, sha1OrRev] = resolved.split('#')
> +    const fileName = urlToName(resolved.split('#')[0])
> +
> +    if (resolved.startsWith('https://codeload.github.com/')) {
> +      let s = resolved.split('/')
> +      resolved = `git+https://github.com/${s[3]}/${s[4]}.git#${s[6]}`

Good idea! done
