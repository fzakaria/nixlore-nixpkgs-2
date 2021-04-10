From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-websocket: init at 4.9.0
Date: Sat, 10 Apr 2021 16:38:37 +0000
Message-ID: <119057.rc611065913@nixpkgs.nixlore.dev>
In-Reply-To: <119057@nixpkgs.nixlore.dev>
References: <119057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119057#discussion_r611065913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-websocket.nix b/pkgs/applications/video/obs-studio/obs-websocket.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qtbase obs-studio asio_1_10 websocketpp ];
> +
> +  dontWrapQtApps = true;
> +
> +  cmakeFlags = with lib; [
> +    "-DLIBOBS_INCLUDE_DIR=${obs-studio.src}/libobs"

```suggestion
  cmakeFlags = [
    "-DLIBOBS_INCLUDE_DIR=${obs-studio.src}/libobs"
```
