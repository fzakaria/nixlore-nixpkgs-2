From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: hotfix
Date: Wed, 05 Apr 2023 23:53:37 +0000
Message-ID: <224878.rc1159151164@nixpkgs.nixlore.dev>
In-Reply-To: <224878.patch.8353c2cc9ce6@nixpkgs.nixlore.dev>
References: <224878@nixpkgs.nixlore.dev> <224878.patch.8353c2cc9ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224878#discussion_r1159151164
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24075,7 +24075,7 @@ with pkgs;
>  
>    wavpack = callPackage ../development/libraries/wavpack { };
>  
> -  wayland = callPackage ../development/libraries/wayland { };
> +  wayland = darwin.apple_sdk_11_0.callPackage ../development/libraries/wayland { };

Is there a better solution on the way here? This is fine as a hotfix but I'd rather wayland wasn't using a special darwin callPackage long term…
