From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Mon, 14 Jun 2021 12:02:34 +0000
Message-ID: <126599.rc650884764@nixpkgs.nixlore.dev>
In-Reply-To: <126599.rc650874237@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.rc650874237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r650884764
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uade123/default.nix b/pkgs/applications/audio/uade123/default.nix
> @@ -1,25 +1,74 @@
> [...]
> +  ];
>  
>    enableParallelBuilding = true;
> +
>    hardeningDisable = [ "format" ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/mod2ogg2.sh \

That script has been part of the installation step of the project with its .sh extension intact for almost 16 years, I don't see the point in deviating from that now. Changing it would likely be an annoyance more than anything else IMO.

ALSA also ships some script(s) with .sh extension. [We even `wrapProgram` them as well.](https://github.com/NixOS/nixpkgs/blob/19c5fd76f885e63ee030037254cc93d1006f3387/pkgs/os-specific/linux/alsa-project/alsa-utils/default.nix#L20)
