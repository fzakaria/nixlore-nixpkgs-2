From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 3.3.5 -> 3.3.8
Date: Sun, 05 Feb 2023 19:26:05 +0000
Message-ID: <212926.rc1096793828@nixpkgs.nixlore.dev>
In-Reply-To: <212926.rc1096647353@nixpkgs.nixlore.dev>
References: <212926@nixpkgs.nixlore.dev> <212926.rc1096647353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212926#discussion_r1096793828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
> @@ -55,18 +64,6 @@ buildPythonPackage rec {
> [...]
> -  # Mailman assumes that those scripts in $out/bin are Python scripts. Wrapping
> -  # them in shell code breaks this assumption. Use the wrapped version (see
> -  # wrapped.nix) if you need the CLI (rather than the Python library).
> -  #
> -  # This gives a properly wrapped 'mailman' command plus an interpreter that
> -  # has all the necessary search paths to execute unwrapped 'master' and
> -  # 'runner' scripts.
> -  dontWrapPythonPrograms = true;

That was a typo. There's only a module. I guess we need someone who uses that to make sure it still works.
cc @Ma27 @alyssais @sorpaas @wentasah @petabyteboy
