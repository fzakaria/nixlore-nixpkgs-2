From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 3.3.5 -> 3.3.8
Date: Thu, 09 Feb 2023 17:55:29 +0000
Message-ID: <212926.rc1101835793@nixpkgs.nixlore.dev>
In-Reply-To: <212926.rc1096647353@nixpkgs.nixlore.dev>
References: <212926@nixpkgs.nixlore.dev> <212926.rc1096647353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212926#discussion_r1101835793
X-GitHub-Login: alyssais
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

I'm pretty sure this isn't going to work.  As the comment says, Mailman tries to execute programs from its configured `bin_dir` (which is set to `"${pkgs.mailmanPackages.mailman}/bin"` by the NixOS module) with a Python interpreter, which would break if it were wrapped.

We used to have a wrapped mailman in `systemPackages` so that running mailman commands directly would work without interfering with the Mailman master's running of its internal commands, but that seems to have got lost at some point.  We can look more into that, but it shouldn't be part of or block this update.
