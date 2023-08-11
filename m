From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Fri, 11 Aug 2023 15:34:38 +0000
Message-ID: <247527.rc1291514713@nixpkgs.nixlore.dev>
In-Reply-To: <247527.patch.9437e4da350a@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.patch.9437e4da350a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1291514713
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -132,6 +132,13 @@ let
> [...]
>  in
>  
> +assert (lib.isList curlOpts) -> lib.warn ''
> +    fetchurl for ${toString (builtins.head urls_)}: curlOpts is a list (${lib.generators.toPretty { multiline = false; } curlOpts}), which is not supported anymore.
> +    - If you wish to get the same effect as before, for elements with spaces (even if escaped) to expand to multiple curl arguments, use a string argument instead:
> +      curlOpts = ${lib.strings.escapeNixString (toString curlOpts)};
> +    - If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
> +      curlOptsList = [ ${lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts} ];'' true;

... what is the benefit of moving this away from its point of use? The `assert` makes it look like it's a hard check, but it's actually `assert true`, and it's only a warning. What was wrong with the old code, is this worth a refactor?
