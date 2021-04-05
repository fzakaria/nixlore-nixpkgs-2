From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 13:56:17 +0000
Message-ID: <118479.rc607101498@nixpkgs.nixlore.dev>
In-Reply-To: <118479.patch.acbfd3f7c09e@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev> <118479.patch.acbfd3f7c09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#discussion_r607101498
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -210,6 +211,15 @@ stdenv.mkDerivation {
> [...]
> +
> +    tests.devDoesNotDependOnLLVM = stdenv.mkDerivation {
> +      name = "mesa-dev-does-not-depend-on-llvm";
> +      buildCommand = ''
> +        mkdir $out
> +        echo ${self.dev} >>$out/derivations
> +      '';
> +      disallowedRequisites = [ llvmPackages.llvm self.drivers ];

That `self` part looks a bit strange to me. IIRC it should also be possible to add `mesa` to the arguments and use:
```suggestion
      disallowedRequisites = [ llvmPackages.llvm mesa.drivers ];
```

Not sure what's better though...
