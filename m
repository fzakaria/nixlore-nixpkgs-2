From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkterm: init at 1.1.1
Date: Thu, 10 Mar 2022 19:46:15 +0000
Message-ID: <163581.rc824096853@nixpkgs.nixlore.dev>
In-Reply-To: <163581.patch.14f5d22b4e17@nixpkgs.nixlore.dev>
References: <163581@nixpkgs.nixlore.dev> <163581.patch.14f5d22b4e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163581#discussion_r824096853
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkterm/default.nix b/pkgs/tools/misc/gtkterm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "Jeija";
> +    repo = "gtkterm";
> +    rev = "${version}";
> +    sha256 = "0s2cx8w1n8d37pl80gll5h6dyvbqrfcam8l4wmvnqqww9jml6577";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkg-config

When pressing the Log -> To file button, the app crashes as follows:
```
(gtkterm:124289): GLib-GIO-ERROR **: 20:43:38.383: No GSettings schemas are installed on the system
```
You can fix that by adding `wrapGAppsHook`:
```suggestion
    meson ninja pkg-config wrapGAppsHook
```
