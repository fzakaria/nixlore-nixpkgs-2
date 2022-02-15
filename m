From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Tue, 15 Feb 2022 12:28:19 +0000
Message-ID: <158716.rc806778574@nixpkgs.nixlore.dev>
In-Reply-To: <158716.rc805125007@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev> <158716.rc805125007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#discussion_r806778574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/plasma-framework.nix b/pkgs/development/libraries/kde-frameworks/plasma-framework.nix
> @@ -17,4 +17,15 @@ mkDerivation {
>      qtquickcontrols2
>    ];
>    propagatedBuildInputs = [ kpackage kservice qtbase ];
> +  patches = [
> +    # patches included in 5.91, fix activity panel pushing windows in wayland
> +    (fetchpatch {
> +      url = "https://invent.kde.org/frameworks/plasma-framework/-/commit/d40d36057a0ee9fcb4badc7ff8b56844da79dfc8.diff";
> +      sha256 = "09dmzx7dmcjjbw4gm3hrxbmkmqx614h6kznhvbfr9vcw88ymc6a9";

You can't generate the hash with tooling. You need to plump in a wrong one into fetchpatch and then try to build it once.
