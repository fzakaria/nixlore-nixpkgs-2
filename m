From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdevil: fix brightness wonkiness on some laptops
Date: Thu, 16 Jun 2022 18:17:00 +0000
Message-ID: <177852.rc899396139@nixpkgs.nixlore.dev>
In-Reply-To: <177852.rc898827440@nixpkgs.nixlore.dev>
References: <177852@nixpkgs.nixlore.dev> <177852.rc898827440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177852#discussion_r899396139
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

Upstream merged, updated to point to the right commit.
