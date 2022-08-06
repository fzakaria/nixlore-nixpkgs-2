From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 06 Aug 2022 00:58:22 +0000
Message-ID: <183051.rc939460317@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc930583779@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc930583779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939460317
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -165,14 +172,14 @@ let
>        # "com_github_googleapis_googleapis"
>        # "com_github_googlecloudplatform_google_cloud_cpp"
>        "com_github_grpc_grpc"
> -      "com_google_protobuf"
> +      # Fails with the error: /build/output/external/com_google_protobuf/BUILD.bazel:50:8: in cmd attribute of genrule rule @com_google_protobuf//:link_proto_files: $(PROTOBUF_INCLUDE_PATH) not defined
> +      # "com_google_protobuf"

The tensorflow derivation runs configure: https://github.com/NixOS/nixpkgs/blob/9da9722e432e40d877e07cdee44e896ae426f874/pkgs/development/python-modules/tensorflow/default.nix#L345, which picks up `PROTOBUF_INCLUDE_PATH` like this: https://sourcegraph.com/github.com/tensorflow/tensorflow@b9c969ef42b3a1172af3a79f3497aee74f3658c0/-/blob/configure.py?L1016-1018, jaxlib doesn't have the equivalent configuration logic, but we can specify `--define=PROTOBUF_INCLUDE_PATH="${protobuf-core}/include"` in the bazel flags explicitly.
