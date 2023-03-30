From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Thu, 30 Mar 2023 15:39:14 +0000
Message-ID: <223861.rc1153451166@nixpkgs.nixlore.dev>
In-Reply-To: <223861.rc1153153435@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev> <223861.rc1153153435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#discussion_r1153451166
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -115,8 +115,6 @@ let
>      ''
>        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
>        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
> -      ${lib.optionalString (system == "x86_64-linux") "NIX_LIB64_IN_SELF_RPATH=1"}
> -      ${lib.optionalString (system == "mipsel-linux") "NIX_LIB32_IN_SELF_RPATH=1"}

I think I follow, and quite possibly this change is too ambitious. My naïve thinking was that given the explicit dependencies of Nix, there shouldn't ever be multiple library search paths, only one set of paths per target.

However, assuming nixpkgs wants to keep the `NIX_LIB*_IN_SELF_RPATH` API, this change also fixes what I consider a genuine bug: that `NIX_LIB*_IN_SELF_RPATH` are set according to the *build* platform, not the target platform.
See https://github.com/NixOS/nixpkgs/issues/221350 for an example where the builder platform (x86_64-linux vs aarch64-linux) decides whether `NIX_LIB*_IN_SELF_RPATH` is set, *not* the target platform which is the same (and non-multilib).

So, can I move the setting of `NIX_LIB*_IN_SELF_RPATH` somewhere that depends on the target/host platform? `pkgs/stdenv/linux/default.nix` is itself prefixed with

```assert crossSystem == localSystem;```

and thus cannot decide whether to set `NIX_LIB*_IN_SELF_RPATH`. No?
