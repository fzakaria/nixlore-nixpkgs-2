From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Tue, 25 Oct 2022 14:40:19 +0000
Message-ID: <185756.rc1004580432@nixpkgs.nixlore.dev>
In-Reply-To: <185756.patch.134d3cf7f827@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev> <185756.patch.134d3cf7f827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#discussion_r1004580432
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -40,6 +40,8 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ pkg-config protobuf go-protobuf makeWrapper protoc-gen-go-grpc ];
>  
> +  # package still builds but the vendor isn't reproducible with go > 1.17: nix-build -A $name.go-modules --check
> +  # may end up needing to mark the package as broken

Marking as broken sounds good to me.
