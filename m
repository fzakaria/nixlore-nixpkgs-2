From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 14:53:00 +0000
Message-ID: <231062.rc1190031794@nixpkgs.nixlore.dev>
In-Reply-To: <231062.rc1189962969@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.rc1189962969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1190031794
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -1,69 +1,108 @@
> [...]
> +  };
>  
>    nativeBuildInputs = [
>      extra-cmake-modules
>      pkg-config
>      makeWrapper
> +    cargo-make
> +    wxGTK32

Hmm, that was suggested before and the build failed. I tried again to move this to `buildInputs` and indeed it fails again.

> wxWidgets is not installed, as `wx-config` cannot be executed
```
       > error: failed to run custom build command for `espanso-modulo v0.1.0 (/build/source/espanso-modulo)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/espanso-modulo-8653a240257a137b/build-script-build` (exit status: 101)
       >   --- stderr
       >   thread 'main' panicked at 'wxWidgets is not installed, as `wx-config` cannot be executed', espanso-modulo/build.rs:467:5
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/4ysxadjwjrmx68cyddxcc3kzi6ygd4ag-espanso-2.1.8.drv'.
```
This originates from https://github.com/espanso/espanso/blob/97f97a1906b0a54cb3ec20bb52ae6b08e609e9d6/espanso-modulo/build.rs#L450-L468

The problem seems to be that if I add wxGTK32 to buildInputs and remove it from nativeBuildInputs it won't show up in `PATH` and thus `wx-config` is not available during the build.

Having it in both does work, but I'm guessing that's even worse.

Is the problem that it is a build tool (like pkg-config), but also a library/dependency? I don't think I ran into such a problem before, but I'm also confused as I see that almost all other packages have it in `buildInputs`.
