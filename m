From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sun, 15 Oct 2023 09:30:57 +0000
Message-ID: <256153.rc1359841860@nixpkgs.nixlore.dev>
In-Reply-To: <256153.patch.b379d66960b8@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.patch.b379d66960b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1359841860
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/runinmkshell.section.md b/doc/builders/special/runinmkshell.section.md
> @@ -0,0 +1,64 @@
> [...]
> + attrset of the arguments for `mkShell` or the list of the packages.
> +* `prelude`: Code to be pasted just before the script runs the command
> + passed with the arguments. It has access to the arguments using the
> + standard variables such as `$@`.
> +
> +## Function result {#sec-pkgs-runInMkShell-result}
> +
> +This function will always generate a executable script.

It would be good to generate a script in `$out/bin`, "writeScriptBin style". That way the same function can produce for instance a file with just the environment variables for use in different shells (zsh, fish, ...), and potentially other files.
Splitting the executable and the bash library may also help with clarity.

Example files:
- `$out/bin/shell`
- `$out/shell.sh`
- `$out/shell.env`

`.env` could be done later. It's fine to limit this to bash usage for the time being.

I'd suggest not to call it `$out/bin/build-shell` etc, because that would suggest that the shell has to be closely align with some build, which it does not. These files form an interface that's more broadly applicable, including proper _development_ shells that aren't necessarily about any specific build.
