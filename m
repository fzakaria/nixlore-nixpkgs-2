From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Fri, 03 Jul 2020 04:13:59 +0000
Message-ID: <91689.rc449366678@nixpkgs.nixlore.dev>
In-Reply-To: <91689.rc449347873@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev> <91689.rc449347873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#discussion_r449366678
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -199,7 +199,7 @@ stdenv.mkDerivation (args // {
>        -executable ! \( -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \))
>    '';
>  
> -  checkPhase = args.checkPhase or (let
> +  installCheckPhase = args.checkPhase or (let

Yes, with this it seems we have correct flags but we aren't running the checks.

However running the checks results in:
```
Running cargo test --release --target x86_64-apple-darwin --frozen --
    Blocking waiting for file lock on build directory
```
I don't have more time to look at this right now, I can come back to it tomorrow.

I won't bother reverting this as having correct flags without checks seems preferable over the status quo.
