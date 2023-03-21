From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.1
Date: Tue, 21 Mar 2023 14:38:12 +0000
Message-ID: <222356.rc1143493618@nixpkgs.nixlore.dev>
In-Reply-To: <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
References: <222356@nixpkgs.nixlore.dev> <222356.patch.4cd89d210706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222356#discussion_r1143493618
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glualint/default.nix b/pkgs/development/tools/glualint/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      !(builtins.any (suffix: lib.hasSuffix suffix path) suffixDenylist) &&
> +      # Simple library function to remove git related files.
> +      lib.cleanSourceFilter path type
> +    ;
> +  };
> +
> +  pname = "glualint-lib";
> +  version = "0.1.0.0";

I would adjust this so at least Nix reports it correctly. Hopefully upstream will fix this eventually.
