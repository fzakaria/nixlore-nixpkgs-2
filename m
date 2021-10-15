From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 09:50:14 +0000
Message-ID: <140792.rc729681018@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729634203@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729634203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729681018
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

I see. It's input-address so the script can't be anywhere in its inputs or the image will have to be rebuilt. `ca-derivations` could fix that, but that's experimental.
