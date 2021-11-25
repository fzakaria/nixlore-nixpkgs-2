From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nux: init at 0.1.4
Date: Thu, 25 Nov 2021 21:09:45 +0000
Message-ID: <147021.rc757127339@nixpkgs.nixlore.dev>
In-Reply-To: <147021.rc757122130@nixpkgs.nixlore.dev>
References: <147021@nixpkgs.nixlore.dev> <147021.rc757122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147021#discussion_r757127339
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  preFixup = ''
> +    installManPage $releaseDir/build/nux-*/out/nux.1
> +    installShellCompletion $releaseDir/build/nux-*/out/nux.{bash,fish}
> +    installShellCompletion $releaseDir/build/nux-*/out/_nux
> +
> +  '';
> +  nativeBuildInputs = [ asciidoctor installShellFiles ];
> +  buildInputs = [ pkg-config ];

https://nixos.org/manual/nixpkgs/stable/#variables-specifying-dependencies


> A list of dependencies whose host platform and target platform match the new derivation’s. This means a 0 host offset and a 1 target offset from the new derivation’s host platform. This would be called depsHostTarget but for historical continuity. If the dependency doesn’t care about the target platform (i.e. isn’t a compiler or similar tool), put it here, rather than in depsBuildBuild.

> These are often programs and libraries used by the new derivation at run-time, but that isn’t always the case. For example, the machine code in a statically-linked library is only used at run-time, but the derivation containing the library is only needed at build-time. Even in the dynamic case, the library may also be needed at build-time to appease the linker.
