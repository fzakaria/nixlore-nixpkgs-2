From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Mon, 02 Jan 2023 16:52:55 +0000
Message-ID: <208733.rc1060129264@nixpkgs.nixlore.dev>
In-Reply-To: <208733.rc1060127987@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev> <208733.rc1060127987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#discussion_r1060129264
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "Unsupported system: ${system}";
> +
> +  src = fetchurl {
> +    url = {
> +      x86_64-linux = "https://desktop.clickup.com/linux/${appname}-{version}.AppImage";
> +      aarch64-linux = "https://desktop.clickup.com/linux/${appname}-{version}.AppImage";

No, you're right. The AppImage does not work on ARM devices. Fixed and pushed.
