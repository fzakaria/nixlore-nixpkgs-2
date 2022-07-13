From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Wed, 13 Jul 2022 15:23:45 +0000
Message-ID: <179187.rc920213729@nixpkgs.nixlore.dev>
In-Reply-To: <179187.rc919312496@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.rc919312496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r920213729
X-GitHub-Login: mdarocha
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

Yeah, I had that idea also. I would also like to figure out some way to run native nuget binaries outside of `buildDotnetModule` (ie. when running `dotnet` in shell). This would for example fix AOT compilation (which last time I checked, fails.

I would prefer to address this in a separate PR however, since this one is big enough.
