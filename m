From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 3.3.5 -> 3.3.8
Date: Thu, 09 Feb 2023 19:28:35 +0000
Message-ID: <212926.rc1101928123@nixpkgs.nixlore.dev>
In-Reply-To: <212926.rc1096647353@nixpkgs.nixlore.dev>
References: <212926@nixpkgs.nixlore.dev> <212926.rc1096647353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212926#discussion_r1101928123
X-GitHub-Login: kirillrdy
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

I restored the not wrapping of bin files. I might have a look at this as part of an other MR, as least this fixes currently broken on master `mailman-web`

@dotlambda  I am not sure what you mean about remove `sys.executable` ? I assume we still want the files in `bin/`
