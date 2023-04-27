From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.4.0->5.4.1
Date: Thu, 27 Apr 2023 01:05:31 +0000
Message-ID: <227432.rc1178527897@nixpkgs.nixlore.dev>
In-Reply-To: <227432.rc1177810137@nixpkgs.nixlore.dev>
References: <227432@nixpkgs.nixlore.dev> <227432.rc1177810137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227432#discussion_r1178527897
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -67,7 +67,6 @@ let
>          --output_user_root="$bazelUserRoot" \
>          ${cmd} \
>          --curses=no \
> -        -j $NIX_BUILD_CORES \

`bazel-watcher` has `fetchConfigured = false`, that makes it use `bazel fetch` to download dependencies, which doesn't have `-j` or `--jobs`, not sure why it never showed up before:

```
$ bazel fetch --jobs 10 foo
ERROR: --jobs :: Unrecognized option: --jobs
$ bazel --version
bazel 5.1.1- (@non-git)
```
