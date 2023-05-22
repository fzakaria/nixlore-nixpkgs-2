From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Mon, 22 May 2023 08:22:09 +0000
Message-ID: <224834.rc1200138706@nixpkgs.nixlore.dev>
In-Reply-To: <224834.patch.378bf1a6192a@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev> <224834.patch.378bf1a6192a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#discussion_r1200138706
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -2,12 +2,94 @@
> [...]
> +
> +      pathIsDirectory /some/file.nix
> +      => false
> +  */
> +  pathIsDirectory = path:
> +    if pathExists path
> +    then pathType path == "directory"
> +    else false;

```suggestion
    pathExists path && pathType path == "directory";
```

Otherwise we make it look as if the language is broken. Short circuiting `&&` is a very common feature even in strict languages.
