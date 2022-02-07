From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 19:13:04 +0000
Message-ID: <158034.rc800976572@nixpkgs.nixlore.dev>
In-Reply-To: <158034.rc800378885@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.rc800378885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800976572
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

import from derivation. if you supply a path from a package as `source.file` that package has to be built during the evaluation phase, which is a single-threaded process and thus slows down a lot. for that reason (and others) it's disallowed in some installations, so it's best to avoid doing things that require nix to read files from derivation outputs during eval.
