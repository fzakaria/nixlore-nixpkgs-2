From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 06 Aug 2022 01:09:08 +0000
Message-ID: <183051.rc939461567@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc930583779@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc930583779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939461567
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

How `--define` plays into this is a bit poorly documented because its used is discouraged, having been replaced by build settings and toolchains, but make variables in general are documented here: https://bazel.build/reference/be/make-variables, and build variables assigned with `--define` is made available as a make variable.
