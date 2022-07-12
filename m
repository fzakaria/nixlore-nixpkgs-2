From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Tue, 12 Jul 2022 19:04:53 +0000
Message-ID: <179187.rc919312496@nixpkgs.nixlore.dev>
In-Reply-To: <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r919312496
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -1,80 +1,84 @@
> [...]
> +  nugetBinariesToPatch = lib.optionals stdenv.isLinux [
> +    "grpc.tools/2.39.1/tools/linux_x64/protoc"
> +    "grpc.tools/2.39.1/tools/linux_x64/grpc_csharp_plugin"
> +  ];
> +
> +  postConfigure = ''
> +    # Fixes execution of native protoc binaries during build
> +    for binary in $nugetBinariesToPatch; do

I'm not sure how common execution of native binaries from nuget packages is, but maybe this could be apart of `buildDotnetModule` if other packages need it as well. 

Note that this isn't blocking for this PR, I just wanted to point it out.
