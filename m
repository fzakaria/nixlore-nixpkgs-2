From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.25.18 -> 0.25.21
Date: Tue, 05 Jul 2022 17:59:20 +0000
Message-ID: <179404.rc914056452@nixpkgs.nixlore.dev>
In-Reply-To: <179404.rc914042754@nixpkgs.nixlore.dev>
References: <179404@nixpkgs.nixlore.dev> <179404.rc914042754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179404#discussion_r914056452
X-GitHub-Login: bryanasdev000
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

Not for x86, based on the doCheck conditional, I think it is a try to run the application tests before fully disabling it for non x86 arch.

Did a very quick test here, and it built without it, will remove and check if orborg is happy.
