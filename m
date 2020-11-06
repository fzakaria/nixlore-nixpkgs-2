From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 10:23:02 +0000
Message-ID: <102764.rc518656620@nixpkgs.nixlore.dev>
In-Reply-To: <102764.patch.65d60c1259c2@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.patch.65d60c1259c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518656620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  # Remove enum34 requirement if Python >= 3.4. Fix the paths to some
> +  # executables that the Python code runs as subprocesses.
> +  postPatch = ''
> +    substituteAllInPlace Makefile
> +    substituteAllInPlace pypass/command.py
> +    substituteAllInPlace pypass/passwordstore.py
> +    substituteAllInPlace pypass/tests/test_command.py
> +    substituteAllInPlace pypass/tests/test_passwordstore.py

This is all an anti pattern. Import `substituteAll` in the arguments at the top and use:

```nix
  patches = [
    (substitueAll {
      src = ./mark-executables.patch;
      git_exec = "${git}/bin/git";
      grep_exec = "${gnugrep}/bin/grep";
      gpg_exec = "${gnupg}/bin/gpg2";
      tree_exec = "${tree}/bin/tree";
      xclip_exec = "${xclip}/bin/xclip";
    })
  ];
```
