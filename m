From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sun, 23 Apr 2023 14:33:53 +0000
Message-ID: <222981.rc1174592312@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1174592312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +        Create a file set containing all files tracked by a local git repository
> +
> +        TODO: Make this configurable, we might need it in the future
> +
> +        Type:
> +          gitTracked :: Path -> FileSet
> +        */
> +        gitTracked = path:

This module is about the fileset data type and its operations. This code isn't about that at all; it is rather a consumer of the fileset module, just like git itself is a consumer of the OS file system.
A separate `git` module would be more appropriate, or you could add it later. It is somewhat useful for validating the fileset concept and implementation though.
