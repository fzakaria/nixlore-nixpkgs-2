From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 3.3.5 -> 3.3.8
Date: Thu, 09 Feb 2023 18:30:18 +0000
Message-ID: <212926.rc1101873490@nixpkgs.nixlore.dev>
In-Reply-To: <212926.rc1096647353@nixpkgs.nixlore.dev>
References: <212926@nixpkgs.nixlore.dev> <212926.rc1096647353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212926#discussion_r1101873490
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

Here's what happens, btw:

```
mailman[1257]:   File "/nix/store/kngis48gbfl1a2bdmpv6pm243ngplz7s-python3.10-mailman-3.3.8/bin/master", line 2
mailman[1257]:     PATH=${PATH:+':'$PATH':'}
mailman[1257]:          ^
mailman[1257]: SyntaxError: invalid syntax
```

And [here](https://gitlab.com/mailman/mailman/-/blob/74684ddfbc6a365c7f04e72cc849d13992ccc446/src/mailman/commands/cli_control.py#L120-131) is one of the places in Mailman where it does that.
