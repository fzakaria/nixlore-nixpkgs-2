From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Mon, 23 Oct 2023 22:16:07 +0000
Message-ID: <256153.rc1369316635@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1359841860@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1359841860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1369316635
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

`print-dev-env` dumps a bash `declare -p` after jumping through some hoops. That's hard for other software to ingest, so maybe it should be [dotenv](https://github.com/motdotla/dotenv)? Although dotenv may not actually be easy for shells to parse, paradoxically, because of `"\n"`. I really don't know what's best at this point, and I'm ok to postpone the actual `.env` file.
