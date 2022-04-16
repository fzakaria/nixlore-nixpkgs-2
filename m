From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperion-ng: init at 2.0.12
Date: Sat, 16 Apr 2022 11:56:46 +0000
Message-ID: <168897.rc851620285@nixpkgs.nixlore.dev>
In-Reply-To: <168897.patch.1feb9840e1eb@nixpkgs.nixlore.dev>
References: <168897@nixpkgs.nixlore.dev> <168897.patch.1feb9840e1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168897#discussion_r851620285
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hyperion-ng/default.nix b/pkgs/applications/video/hyperion-ng/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hyperion-project";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-J31QaWwGNhIpnZmWN9lZEI6fC0VheY5X8fGchQqtAlQ=";
> +  };
> +
> +  buildInputs = [ libxcb qtbase qtsvg python3 qtserialport mbedtls libcec flatbuffers protobuf libusb1 hidapi libXrandr qtx11extras libX11 avahi-compat wrapQtAppsHook];

`wrapQtAppsHook` should go to `nativeBuildInputs`

(btw I actually prefer one package per line, also will be nice to format the file with nixpkgs-fmt)
