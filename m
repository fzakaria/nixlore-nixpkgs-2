From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -mtune= validation, add ARM, add fallbacks
Date: Sat, 10 Dec 2022 11:37:51 +0000
Message-ID: <205091.rc1045074939@nixpkgs.nixlore.dev>
In-Reply-To: <205091.rc1044230825@nixpkgs.nixlore.dev>
References: <205091@nixpkgs.nixlore.dev> <205091.rc1044230825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205091#discussion_r1045074939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -102,6 +102,51 @@ let
> [...]
> +       else if isClang then
> +         {
> +           cortex-a53             = versionAtLeast ccVersion "3.9"; # llvm dfc5d1
> +         }.${tune} or false
> +       else false)
> +    else if targetPlatform.isPower then
> +      # powerpc does not support -march
> +      true

> Does that mean PPC will accept all mtune flags?

Not quite; it means that nixpkgs *won't filter out* any `gcc.tune` values, and will pass them along as `-mtune=` flags.  If they are bogus, the build will fail.

The flag-filtering functions deal with two situations:

- A flag is accepted by newer versions of gcc but rejected by older versions that are still present in the bootstrap-files.
- A flag is accepted by gcc but rejected by clang

This also lets us avoid having to hand-maintain a table with every possible tuning flag.  We only track the ones that are accepted by one compiler but rejected by a different one, in situations where we care about both compilers.

This isn't really clear from the code, either from my PR or the preexisting `isGccArchSupported`, so I'll push an additional commit that adds the reasoning above as a comment.
