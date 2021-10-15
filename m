From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 09:31:54 +0000
Message-ID: <140792.rc729669039@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729634203@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729634203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729669039
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -209,11 +209,67 @@ rec {
> [...]
> +                        (name: lib.head (builtins.match ".*(${builtins.storeDir}.*${name}).*" testScript'))
> +                        packageNames;
> +                    allPaths = lib.concatStringsSep "\n" (filePaths ++ outputPaths);
> +                    allPathsWithContext = builtins.appendContext allPaths context;
> +                  in
> +                    lib.optional
> +                      (builtins.hasContext testScript')
> +                      (pkgs.writeText "test-script-context" allPathsWithContext);

Yeah, I tried using it, but unfortunately it doesn't accomplish the important task the mess above does - removing `testScript'` from the dependency graph. Using `writeDirectReferencesToFile` would be the same as just installing a `writeText`ed version of `testScript'`, for the purposes of this.
