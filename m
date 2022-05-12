From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Thu, 12 May 2022 13:05:17 +0000
Message-ID: <172366.rc871356087@nixpkgs.nixlore.dev>
In-Reply-To: <172366.patch.3e385d9a8262@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.patch.3e385d9a8262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r871356087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  deps = [ dieHook ]
> +    # https://github.com/NixOS/nixpkgs/issues/148189
> +    ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) darwin.cctools;
> +
> +  substitutions = {
> +    cc = let
> +      san = lib.escapeShellArgs (map (s: "-fsanitize=${s}") sanitizers);
> +    in "${cc}/bin/cc ${san}";

```suggestion
    cc = "${cc}/bin/cc ${lib.escapeShellArgs (map (s: "-fsanitize=${s}") sanitizers)}";
```
Why do we even need other sanitize flags for aarch64?
