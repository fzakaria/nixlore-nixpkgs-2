From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 07:37:38 +0000
Message-ID: <158034.rc800378885@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800378885
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +# Processes a single source from inside the list
> +# Returns the contents of the wordlist if passed in a path, otherwise joins the
> +# list of strings with newlines
> +processOne = source:
> +  if source ? file
> +  then
> +    builtins.readFile source.file

this will cause IFD if `file` comes from a derivation. `makeFileFromList` should be a derivation that concatenates all inputs to avoid that. could be as simple as passing the passing a lone input path or otherwise a `runCommand` that runs all the sources through `cat` to an output file, where `words` inputs are of course turned into files with `writeText` first as you are doing now.
