From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdevil: fix brightness wonkiness on some laptops
Date: Thu, 16 Jun 2022 08:28:13 +0000
Message-ID: <177852.rc898832467@nixpkgs.nixlore.dev>
In-Reply-To: <177852.rc898827440@nixpkgs.nixlore.dev>
References: <177852@nixpkgs.nixlore.dev> <177852.rc898827440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177852#discussion_r898832467
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/powerdevil.nix b/pkgs/desktops/plasma-5/powerdevil.nix
> @@ -9,6 +9,13 @@
>  mkDerivation {
>    pname = "powerdevil";
>    nativeBuildInputs = [ extra-cmake-modules kdoctools ];
> +  patches = [
> +    # Fix https://bugs.kde.org/show_bug.cgi?id=454161
> +    (fetchpatch {
> +      url = "https://invent.kde.org/plasma/powerdevil/-/merge_requests/94.patch";

Agreed, though I'm hoping upstream will merge the change soon.
