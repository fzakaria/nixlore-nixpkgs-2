From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Mon, 22 May 2023 08:20:12 +0000
Message-ID: <224834.rc1200136339@nixpkgs.nixlore.dev>
In-Reply-To: <224834.patch.378bf1a6192a@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev> <224834.patch.378bf1a6192a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#discussion_r1200136339
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -2,12 +2,94 @@
> [...]
> +
> +      pathType /some/file.nix
> +      => "regular"
> +  */
> +  pathType =
> +    # Introduced in Nix 2.14
> +    builtins.readFileType or
> +    (path:

```suggestion
    builtins.readFileType or
    # Nix <2.14 compatibility shim
    (path:
```
Same info, but more useful to a sporadic user.
