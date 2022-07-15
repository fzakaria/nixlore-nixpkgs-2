From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka-comfy: cleanup, 0.2.1 -> 0.3.1
Date: Fri, 15 Jul 2022 20:44:55 +0000
Message-ID: <181633.rc922505035@nixpkgs.nixlore.dev>
In-Reply-To: <181633.rc922500890@nixpkgs.nixlore.dev>
References: <181633@nixpkgs.nixlore.dev> <181633.rc922500890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181633#discussion_r922505035
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -1,14 +1,18 @@
> [...]
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "protesilaos";
> +    repo = "iosevka-comfy";
> +    rev = version;
> +    sha256 = "sha256-Ki3/8REmVb1XtvchdLZJ9Zc+EoP3LP9tvruuP/K1Xpo=";
> +  };
> +  privateBuildPlan = /. + ((builtins.unsafeDiscardStringContext src.outPath)

> Doesn't `${src}/private-build-plans.toml work?`

If by that, you mean passed in qoutes, so it becomes a string, then no, unfortunately not.
The reason for this can be seen in the first commit of this PR. I am attempting to differentiate between a path and a string in order to not break anything when this variable has been used to directly pass in the buildplan as a string. Therefore I need to have it somehow as an actual path type. But ofborg ist not happy with it.

> Not sure if this counts as IFD, does it matter how it's used in makeIosevkaFont down below?

I dont think this is an IFD because everything can be prefetched. But it still complains that it cannot be evaluated "purely".
