From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Sun, 23 Apr 2023 21:14:14 +0000
Message-ID: <227301.rc1174653468@nixpkgs.nixlore.dev>
In-Reply-To: <227301.rc1173246493@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev> <227301.rc1173246493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#discussion_r1174653468
X-GitHub-Login: SuperSandro2000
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

```suggestion
  qownnotes = darwin.apple_sdk_11_0.callPackage ../applications/office/qownnotes {
```
for linux that wrapper is a noop
