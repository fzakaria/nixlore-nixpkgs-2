From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: init at 2.0.0
Date: Mon, 24 Jan 2022 19:51:36 +0000
Message-ID: <149726.rc791101015@nixpkgs.nixlore.dev>
In-Reply-To: <149726.patch.46dd7f68f389@nixpkgs.nixlore.dev>
References: <149726@nixpkgs.nixlore.dev> <149726.patch.46dd7f68f389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149726#discussion_r791101015
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/qldb --help
> +    $out/bin/qldb --version | grep 'qldb ${version}'
> +  '';

You could use [`testVersion`](https://github.com/NixOS/nixpkgs/blob/1b1fe46bb1f2d86cd47353c8d921f6c09677b294/pkgs/build-support/trivial-builders.nix#L785) to do this :)
