From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 02:52:26 +0000
Message-ID: <125184.rc643614802@nixpkgs.nixlore.dev>
In-Reply-To: <125184.r673738977@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.r673738977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r643614802
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -200,7 +200,7 @@ qtModule {
>  
>    buildInputs = optionals stdenv.isDarwin (with darwin; [
>      cups
> -    apple_sdk.libs.sandbox
> +    (assert stdenv.isx86_64; apple_sdk.libs.sandbox) #FIXME: aarch64-darwin evaluation

Adding a `sandbox` definition for the new sdk is straightfoward, but this works too.
