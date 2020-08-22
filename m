From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 22 Aug 2020 23:43:14 +0000
Message-ID: <95369.rc475149698@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r475149698
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1445,6 +1445,39 @@ self: super: {
> [...]
> +
> +  Spock-core = dontCheck self.Spock-core;
> + 
> +  stm-containers = dontCheck self.stm-containers;
> +
> +  stm-hamt = doJailbreak self.stm-hamt;
> +
> +  monoidal-containers = doJailbreak self.monoidal-containers;

This looks good now. Ideally we would have a comment for why the tests not work, but that's okay.

What would be really cool would be upstream issues to request a loosening of the bounds of the jailbreaked packages and a link to the issue here. The reason is, that we don‘t really want to collect more and more indefinite cruft in this file. So when we have an issue linked, we can tell, when the jailbreak is not needed anymore. (We actually have tooling to search for closed issues in comments.)

At this point it's a lot to ask, I know. I am mainly mentioning it for the future, but if you are not fed up by now, it would be the cherry on the top of this PR.
