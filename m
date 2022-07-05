From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.25.18 -> 0.25.21
Date: Tue, 05 Jul 2022 18:02:06 +0000
Message-ID: <179404.rc914058507@nixpkgs.nixlore.dev>
In-Reply-To: <179404.rc914042754@nixpkgs.nixlore.dev>
References: <179404@nixpkgs.nixlore.dev> <179404.rc914042754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179404#discussion_r914058507
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -1,28 +1,45 @@
> [...]
>  
> -  preCheck = "export HOME=$(mktemp -d)";
> +  vendorSha256 = "sha256-wL8Unht/ZRAGDuC/U4SFV5PdExy78F4DMyM8+7CMtOY=";
>  
>    # TODO investigate why some config tests are failing
>    doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
> +  # Required to workaround install check error:
> +  preCheck = "export HOME=$(mktemp -d)";

Please update the comment them. It gives an impression that this is only there for `installCheckPhase`.
