From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sun, 23 Apr 2023 14:40:20 +0000
Message-ID: <222981.rc1174593352@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1174593352
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +                    if pred set
> +                    then type
> +                    else null
> +              ) (directoryEntries path tree);
> +          in create (filterTree base "directory");
> +
> +        /*
> +        Limit a file set to only the files for which any path component satisfies some predicate.

Matching any component seems a bit odd. Do you have a motivating use case for this?
Also since this is about components, I have a feel for what the last component means, but what determines the first?
