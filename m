From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 01:59:50 +0000
Message-ID: <222981.rc1230334545@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230334545
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +    else if ! pathExists value then
> +      throw "lib.fileset.${function}: Expected ${context} \"${toString value}\" to be a path that exists, but it doesn't."
> +    else
> +      _singleton value;
> +
> +  # Nest a tree under some further components
> +  # Type: Path -> [ String ] -> <tree> -> <tree>
> +  _nestTree = targetBase: extraComponents: tree:

This seems a bit over-specific to the way you use it, but actually this one may be worth generalising to `Path -> <tree> -> <tree>` and exposing it eventually. It sure would make both the implementation and the call sites easier to grok (while not necessarily less verbose). But I suppose this also has performance considerations, which are worth noting in the comment.
