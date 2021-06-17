From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Thu, 17 Jun 2021 14:22:49 +0000
Message-ID: <126758.rc653614488@nixpkgs.nixlore.dev>
In-Reply-To: <126758.rc653610780@nixpkgs.nixlore.dev>
References: <126758@nixpkgs.nixlore.dev> <126758.rc653610780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758#discussion_r653614488
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  # Run old checkPhase, but only succeed if it fails
> +  assertFail = old: {
> +    # write old checkPhase into a shell script, so we can check for
> +    # the phase to fail even though we have `set -e`.
> +    checkPhase = ''
> +      if source "${writeShellScript "old-check-phase" old.checkPhase}" 2>/dev/null; then

I personally think it's a bad convention - but yes then use escapeShellArg.
