From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: make reproducible
Date: Sat, 31 Oct 2020 22:02:41 +0000
Message-ID: <102280.rc515544956@nixpkgs.nixlore.dev>
In-Reply-To: <102280.patch.f4b8ad00bb4c@nixpkgs.nixlore.dev>
References: <102280@nixpkgs.nixlore.dev> <102280.patch.f4b8ad00bb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102280#discussion_r515544956
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -42,6 +42,9 @@ stdenv.mkDerivation rec {
>      guile libxml2
>    ];
>  
> +  # Make reproducible. Don't ask.

We should expand on this comment. Example:

```
Make sure to use a static value for the timeout. If we do not set a value here autogen will select one based on the execution time of the configure phase which is not really reproducible.
```
