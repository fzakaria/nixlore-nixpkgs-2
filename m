From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Sat, 30 Jan 2021 20:47:09 +0000
Message-ID: <106984.c770278247@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770278247
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this seems to improve things.

```diff
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 48a3ebb32df..49d662b263f 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -252,7 +252,7 @@ stdenv.mkDerivation {

     # Ensure consistent LC_VERSION_MIN_MACOSX and remove LC_UUID.
     + optionalString stdenv.targetPlatform.isMacOS ''
-      echo "-sdk_version 10.12 -no_uuid" >> $out/nix-support/libc-ldflags-before
+      echo "-macosx_version_min 10.12 -sdk_version 10.12 -no_uuid" >> $out/nix-support/libc-ldflags-before
     ''

     ##
```

This is similar advice to the comment here from @kalbasit: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749721812

It takes too long to build with this patch, so I'm not sure how to set `-macosx_version_min 10.12` only for bazel.

The error then progresses to:
```
Execution platform: //:default_host_platform
[728 / 838] 15 actions running
    Compiling src/core/ext/filters/client_channel/client_channel.cc; 4s local
    @com_github_grpc_grpc//:grpc_lb_policy_weighted_target; 3s local
    Compiling src/main/protobuf/failure_details.pb.cc; 2s local
    Compiling src/main/protobuf/command_server.pb.cc; 2s local
    Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 2s local
    Compiling absl/time/internal/cctz/src/time_zone_format.cc; 1s local
    Compiling absl/time/internal/cctz/src/time_zone_libc.cc; 1s local
    Compiling absl/time/internal/cctz/src/time_zone_info.cc; 0s local ...
In file included from external/com_github_grpc_grpc/src/core/ext/filters/client_channel/lb_policy/xds/eds.cc:36:
In file included from external/com_github_grpc_grpc/src/core/ext/xds/xds_client.h:27:
In file included from external/com_github_grpc_grpc/src/core/ext/xds/xds_api.h:30:
external/com_github_google_re2/re2/re2.h:973:8: error: thread-local storage is not supported for the current target
extern thread_local const RE2* context;
       ^
1 error generated.
[728 / 838] 15 actions running
```
