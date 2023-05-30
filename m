From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Tue, 30 May 2023 12:35:39 +0000
Message-ID: <222981.rc1210207680@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1210207680
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,856 @@
> [...]
> +  /*
> +  Import a file set into the store.
> +  This function takes an attribute set as an argument with these attributes:
> +
> +  - `fileset`: The set of files to import into the store.
> +    Use the `lib.fileset` combinator functions to define this value.
> +
> +  - `entryPoint`: The local directory that the resulting directory should focus on, meaning that if you `cd` into the resulting directory, all files in the fileset are accessible at paths relative to the `entryPoint`.

Note: I'm purposefully writing this comment _before_ I've looked into the implementation, so that I have the perspective of a user who is not already familiar with this. I find "the resulting directory should focus on" (also used in fileset.section.md) unclear.  What does it mean for a directory to be "focused" on something?  Paths are always absolute, so it's not like the paths in my fileset will be interpreted relative to entryPoint.  Is entryPoint just a way of choosing what level of the shared parents of all the files in the set the directory in the store should represent?
