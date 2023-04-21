From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Fri, 21 Apr 2023 02:32:37 +0000
Message-ID: <227301.rc1173246493@nixpkgs.nixlore.dev>
In-Reply-To: <227301.patch.57de621aaef7@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev> <227301.patch.57de621aaef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#discussion_r1173246493
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11526,9 +11526,13 @@ with pkgs;
>  
>    qovery-cli = callPackage ../tools/admin/qovery-cli { };
>  
> -  qownnotes = darwin.apple_sdk_11_0.callPackage ../applications/office/qownnotes {
> +  qownnotes-qt5 = if stdenv.isDarwin then darwin.apple_sdk_11_0.callPackage ../applications/office/qownnotes {

Renaming qownnotes to qownnotes-qt5 is unnecessary. Keeping the original name is fine, otherwise we need to add aliases (`pkgs/top-level/aliases.nix`).
