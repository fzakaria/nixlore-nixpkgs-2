From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Wed, 04 Jan 2023 10:13:48 +0000
Message-ID: <206934.rc1061326963@nixpkgs.nixlore.dev>
In-Reply-To: <206934.rc1061322293@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev> <206934.rc1061322293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#discussion_r1061326963
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -54,7 +54,7 @@ let
>        srcs.remote_java_tools_for_testing
>        srcs."coverage_output_generator-v2.6.zip"
>        srcs.build_bazel_rules_nodejs
> -      srcs."android_tools_pkg-0.26.0.tar.gz"
> +      srcs."android_tools_pkg-0.27.0.tar.gz"
>        srcs."zulu11.56.19-ca-jdk11.0.15-linux_x64.tar.gz"

You will need a fix above though (which I think is the reason why these archives where first introduced):

```diff
-    urls = d.urls;
+    urls = d.urls or [d.url];
```
