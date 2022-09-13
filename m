From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 13 Sep 2022 10:25:25 +0000
Message-ID: <188301.rc969442622@nixpkgs.nixlore.dev>
In-Reply-To: <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r969442622
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
>  
>    canCleanSource = src: src ? _isLibCleanSourceWith || !(pathHasContext (toString src));
>  
> +  /*
> +    Get all files (recursively) that pass a filter function. Unlike other source

```suggestion
    Get all files and symlinks that pass a filter function, by scanning directories recursively, unconditionally. Unlike other source
```
