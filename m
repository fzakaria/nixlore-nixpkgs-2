From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 04 Jul 2022 20:01:41 +0000
Message-ID: <179822.rc913249107@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r913249107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -0,0 +1,179 @@
> [...]
> +    python39 # 78 requires python up to 3.9
> +    rustc
> +    rustc.llvmPackages.llvm # for llvm-objdump
> +    which
> +    zip
> +  ] ++ lib.optionals (lib.versionOlder version "91") [
> +    autoconf213
> +    yasm

This had a comment `# to buid icu? seems weird` in 78.
