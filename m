From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: init at 0.6.38
Date: Sat, 31 Dec 2022 16:13:48 +0000
Message-ID: <208393.rc1059660121@nixpkgs.nixlore.dev>
In-Reply-To: <208393.patch.2e59fd5ffc1a@nixpkgs.nixlore.dev>
References: <208393@nixpkgs.nixlore.dev> <208393.patch.2e59fd5ffc1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208393#discussion_r1059660121
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31280,6 +31280,10 @@ with pkgs;
>  
>    octoprint = callPackage ../applications/misc/octoprint { };
>  
> +  oculante = callPackage ../applications/graphics/oculante {
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation;

Please don't inherit in all-packages.nix, use `darwin` directly instead, also this is unused
