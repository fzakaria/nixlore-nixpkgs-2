From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 20.0.2 -> 20.0.7
Date: Thu, 28 May 2020 12:07:23 +0000
Message-ID: <89105.rc431785716@nixpkgs.nixlore.dev>
In-Reply-To: <89105.patch.2bde87923edf@nixpkgs.nixlore.dev>
References: <89105@nixpkgs.nixlore.dev> <89105.patch.2bde87923edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89105#discussion_r431785716
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -37,12 +39,12 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      urls = [
> +      "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz"

Is it ok to move the HTTPS link to the top? That would make `nix-prefetch-url -A mesa.src` more secure, but since Hydra has to build it as well MITM attacks are luckily more difficult anyway.
