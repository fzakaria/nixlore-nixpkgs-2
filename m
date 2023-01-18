From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 18 Jan 2023 16:37:47 +0000
Message-ID: <210423.rc1073779030@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069319503@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069319503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1073779030
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +        if path == dirOf path then { root = path; inherit components; }
> +        else go ([ (baseNameOf path) ] ++ components) (dirOf path);
> +    in go [];
> +
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  /*
> +  Whether the second path is a descendant of the first path, or equal to it.

> But I now see that this doesn't really hold when the paths don't exist

Paths are always fictional things for which existence is irrelevant. It's the file system object it references that matters, and I have yet to come across a standard library that has a type of path that guarantees to be backed by a real file system object. Those objects are files or handles, and usually these objects forget the path. I don't see a problem with terminology that operates on a fictional tree of all paths.

I think we're all clever enough to find arguments for and against everything or weasel our way out. For example: If fictional isn't good, we can't have `hasPrefix` either, because it operates on a fictional set of possible prefixes that may have been used to construct the path.

I guess the real question is whether we can pick an abstraction that works reasonably well for all the operations we want to have on paths?
