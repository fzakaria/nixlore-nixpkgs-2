From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantasia-archive: init at 0.1.10
Date: Wed, 17 May 2023 03:46:01 +0000
Message-ID: <232290.rc1195895263@nixpkgs.nixlore.dev>
In-Reply-To: <232290.patch.4b7f3137d810@nixpkgs.nixlore.dev>
References: <232290@nixpkgs.nixlore.dev> <232290.patch.4b7f3137d810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232290#discussion_r1195895263
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fantasia-archive/default.nix b/pkgs/applications/office/fantasia-archive/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    inherit pname src version;
> +  };
> +
> +  description = "100% free, powerful & feature-rich offline worldbuilding tool that runs on your computer!";
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = "sh -c \"${pname} || ${pname} --disable-gpu-sandbox\"";

As mentioned in the Nix Discord server, this flag was added because the program refuses to start with the GPU sandbox enabled.
