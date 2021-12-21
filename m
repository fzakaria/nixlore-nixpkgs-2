From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.2.1 -> 4.2.2
Date: Tue, 21 Dec 2021 04:58:55 +0000
Message-ID: <151503.rc772828429@nixpkgs.nixlore.dev>
In-Reply-To: <151503.rc772817093@nixpkgs.nixlore.dev>
References: <151503@nixpkgs.nixlore.dev> <151503.rc772817093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151503#discussion_r772828429
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
> @@ -214,14 +214,6 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    # On macOS Monterey, protoc segfaults.
> -    # Issue: https://github.com/bazelbuild/bazel/issues/14216
> -    # Fix: https://github.com/bazelbuild/bazel/pull/14275
> -    (fetchpatch {
> -      url = "https://github.com/bazelbuild/bazel/commit/ae0a6c98d4f94abedbedb2d51c27de5febd7df67.patch";
> -      sha256 = "sha256-YcdxqjTMGI86k1wgFqxJqghv0kknAjlFQFpt4VccCTE=";
> -    })

I didn't remove it until my build stop on error about patch already applied and then I looked at https://github.com/bazelbuild/bazel/blob/master/CHANGELOG.md#release-422-2021-12-02:
```
 + ae0a6c98d4f94abedbedb2d51c27de5febd7df67:
     Enable user_link_flags_feature for macosx cc_toolchain_config
```
it's already included in this release.
