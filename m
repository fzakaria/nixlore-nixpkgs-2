From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Sun, 06 Aug 2023 10:59:18 +0000
Message-ID: <194908.rc1285196050@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.a165bb948013@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.a165bb948013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1285196050
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31373,7 +31373,7 @@ with pkgs;
>    firefox-esr-102 = wrapFirefox firefox-esr-102-unwrapped { };
>    firefox-esr-115 = wrapFirefox firefox-esr-115-unwrapped { };
>  
> -  firefox-bin-unwrapped = callPackage ../applications/networking/browsers/firefox-bin {
> +  firefox-bin-unwrapped = callPackage (if stdenv.isDarwin then ../applications/networking/browsers/firefox-bin/darwin.nix else ../applications/networking/browsers/firefox-bin/linux.nix) {

Does the wrapper work on Darwin? Do we need it?
