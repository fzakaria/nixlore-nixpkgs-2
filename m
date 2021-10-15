From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 08:41:47 +0000
Message-ID: <140792.rc729634203@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.a570f25bfd83@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.a570f25bfd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729634203
X-GitHub-Login: roberth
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

This `writeText` seems to achieve something like the [`writeDirectReferencesToFile`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeDirectReferencesToFile) that I added just a couple of months ago. I think that will simplify the above a lot.
