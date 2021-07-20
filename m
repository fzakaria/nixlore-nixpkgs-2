From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Tue, 20 Jul 2021 16:13:02 +0000
Message-ID: <130663.rc673267199@nixpkgs.nixlore.dev>
In-Reply-To: <130663.rc673053528@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.rc673053528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r673267199
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  doCheck = true;
> +  preCheck = let
> +    var = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
> +  in
> +    ''
> +      export ${var}=$(readlink -f lib)
> +      patchShebangs ..
> +    '';

a quick look says there is about one script per test so that looks unreasonable.
