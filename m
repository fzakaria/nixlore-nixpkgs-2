From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Wed, 27 Jul 2022 03:26:44 +0000
Message-ID: <183051.rc930583779@nixpkgs.nixlore.dev>
In-Reply-To: <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r930583779
X-GitHub-Login: mcwitt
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

I wasn't able to get this working with protobuf in nixpkgs, even after trying several variations on the method in the [tensorflow derivation](https://github.com/NixOS/nixpkgs/blob/9da9722e432e40d877e07cdee44e896ae426f874/pkgs/development/python-modules/tensorflow/default.nix#L286-L289).
