From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Wed, 23 Sep 2020 06:41:47 +0000
Message-ID: <91291.rc493232851@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc491073224@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc491073224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r493232851
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openlp/BUGS b/pkgs/applications/misc/openlp/BUGS
> @@ -0,0 +1,8 @@
> +1. checks must be disabled because they are lacking the qt env.
> +   (see ./lib.nix and https://discourse.nixos.org/t/qt-plugin-path-unset-in-test-phase/)
> +1. segfault on exit. Not a real problem, according to debug log, everything
> +   shuts down correctly. Maybe related to https://forums.openlp.org/discussion/3620/crash-on-exit.
> +   Plan: Wait for OpenLP-3, since it is already in alpha 2
> +   (2020-06-22; news: https://openlp.org/blog/)
> +1. {my,postgre}sql and jenkins are disabled, because probably almost no one uses it and I
> +   (jorsn) didn't test it. If someone needs support, please contact me.

I agree with Jon, I don't think users will ever find this file. It's better to move this to a comment inside the main Nix expression, which can be more easily viewed with `nix edit nixpkgs.openlp`. Another option could be to put this inside a meta attribute: there isn't an appropriate one yet but I checked and Nix seems to allow arbitrary attributes:

```
$ nix-env -f. -qa -A hello --json | jq '.hello.meta.bugs' --raw-output
This a list of bugs which affect this software packaged
in Nixpkgs:
  - blabla.
  - blablabla.
```
