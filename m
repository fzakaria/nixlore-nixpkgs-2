From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix build for no_std targets
Date: Fri, 07 Oct 2022 08:39:32 +0000
Message-ID: <190697.rc989841958@nixpkgs.nixlore.dev>
In-Reply-To: <190697.patch.bac7ee320820@nixpkgs.nixlore.dev>
References: <190697@nixpkgs.nixlore.dev> <190697.patch.bac7ee320820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190697#discussion_r989841958
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -38,4 +38,9 @@ rec {
>      if platform ? rustc.platform
>      then builtins.toFile (toRustTarget platform + ".json") (builtins.toJSON platform.rustc.platform)
>      else toRustTarget platform;
> +
> +  # Returns true if the target is no_std
> +  # https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421
> +  toRustTargetNoStd = platform: let rustTarget = toRustTarget platform; in

```suggestion
  IsNoStdTarget = platform: let rustTarget = toRustTarget platform; in
```
