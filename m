From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Sun, 06 Nov 2022 12:59:11 +0000
Message-ID: <199812.rc1014825650@nixpkgs.nixlore.dev>
In-Reply-To: <199812.patch.ec8f8f69bd57@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev> <199812.patch.ec8f8f69bd57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#discussion_r1014825650
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -175,8 +175,8 @@ let
>    */
>    commitIdFromGitRepo =
>      let readCommitFromFile = file: path:
> -        let fileName       = toString path + "/" + file;
> -            packedRefsName = toString path + "/packed-refs";
> +        let fileName       = path + "/" + file;

```suggestion
        let fileName       = path + "/${file}";
```

`+` is left associative and `path + "/"` is a no-op.
