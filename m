From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 10:00:54 +0000
Message-ID: <140792.rc729688051@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729634203@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729634203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729688051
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

Yes, exactly. I would have liked a simpler solution, but there doesn't really seem to be one :/ If `getContext` returned the actual context of the string, this would have been easy, but instead, it returns a bespoke attrset describing the context.
