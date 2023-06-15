From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 17:34:14 +0000
Message-ID: <237610.rc1231346798@nixpkgs.nixlore.dev>
In-Reply-To: <237610.patch.592213ad3f4d@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.patch.592213ad3f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231346798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +173,54 @@ in /* No rec! Add dependencies on this file at the top. */ {
>            ${subpathInvalidReason subpath}'';
>      path + ("/" + subpath);
>  
> +  /*
> +  Whether the second path is a prefix of the first path, or equal to it.
> +  Throws an error if the paths don't share the same filesystem root.

```suggestion
  Whether the first path is a prefix of the second path.
```

It was the wrong way around, and the filesystem root thing really doesn't need to be mentioned, since you can't even produce paths that would cause that error in current Nix.

(applied in latest commit)
