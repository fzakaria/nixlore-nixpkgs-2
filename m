From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Tue, 08 Feb 2022 21:10:56 +0000
Message-ID: <158034.rc802061306@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802061306
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +# Processes the list of paths
> +# Returns either the sole path passed in if it's a singleton list.  Otherwise
> +# creates a wordlist constructed from the various paths.
> +processList = name: paths:
> +  if builtins.length paths == 1
> +  then
> +    head paths

this will probably not work if a user sets eg `environment.worlists.WORDLIST = [ ./wordlist ]` because paths themselves aren't strings. both legs if this condition will need a `toString`, so it might make sense to move the toString into the mapAttrs below instead.
