From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Wed, 01 Jun 2022 21:26:56 +0000
Message-ID: <175653.rc887316538@nixpkgs.nixlore.dev>
In-Reply-To: <175653.rc886309729@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev> <175653.rc886309729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#discussion_r887316538
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -33,7 +33,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

one possible timeline/plan of action:

1. present day: macos sdk when `stdenv.isx86_64` is a museum piece. contemporary software is being erroneously marked wholesale broken on darwin as a result

2. `stdenv` gains a member:
   ```
   isDarwinSDKStillAncient =
     (isDarwin && lib.versionOlder hostPlatform.darwinSdkVersion "10.13")
   ```
   (name is a working title and up for debate)

3. packages gradually replace `broken = isDarwin` with `broken = isDarwinSDKStillAncient`

3.5. *edit: additionally, we try to push those `broken` designations as far up the dependency graph as possible*

4. (optional) PRs newly marking packages as broken on darwin are specially tagged and a github actions bot called clippy.exe autoreplies "did you mean `isDarwinSDKStillAncient`?"
   * this way, well-intentioned committers chasing zhf who nonetheless do not actually use nix on macos don't accidentally break things

5. some indeterminate span of time passes

6. through herculean effort, the macos sdk ceases to be ancient on x86_64-darwin

7. a number of packages are suddenly no longer marked as broken; a majority of build just fine, while the minority of build failures are attended to on a case-by-case basis

8. nixpkgs is scoured for references to `isDarwinSDKStillAncient`; definition and all references are removed

9. by this time, apple have probably stopped shipping macos for x86_64 anyway

10. we reflect fondly on the fact that between (3) and (6), we enjoyed a relative lack of spurious breakages on aarch64-darwin
