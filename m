From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Mon, 14 Jun 2021 14:47:30 +0000
Message-ID: <126599.rc651016217@nixpkgs.nixlore.dev>
In-Reply-To: <126599.rc650874237@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.rc650874237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r651016217
X-GitHub-Login: SuperSandro2000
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

Than it is wrong for 16 years. Binaries should not have an extensions like py, rb, pl or sh.

> Changing it would likely be an annoyance more than anything else IMO.

Nope, it wouldn't because binaries are expected to not have a file extension.

Alsa-info is shipped by Debian/Ubuntu like this: ``/usr/sbin/alsa-info`` and should also be changed to alsa-info in nixos. Thanks for the finding.
