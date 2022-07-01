From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Fri, 01 Jul 2022 22:48:13 +0000
Message-ID: <179817.rc912279619@nixpkgs.nixlore.dev>
In-Reply-To: <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r912279619
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # delete unused postinstall.py line
> +  patchPhase = ''
> +    sed -i '/postinstall.py/d' meson.build
> +  '';
> +
> +  meta = with lib; {
> +    description = "Trim videos quickly";
> +    homepage = "https://gitlab.gnome.org/YaLTeR/video-trimmer";

```suggestion
    inherit (src.meta) homepage;
```
