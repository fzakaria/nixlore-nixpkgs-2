From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: fix ffmpeg issues with systemd
Date: Wed, 02 Aug 2023 13:40:14 +0000
Message-ID: <246751.rc1281923578@nixpkgs.nixlore.dev>
In-Reply-To: <246751.patch.b20ffc17bd08@nixpkgs.nixlore.dev>
References: <246751@nixpkgs.nixlore.dev> <246751.patch.b20ffc17bd08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246751#discussion_r1281923578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -25,7 +27,7 @@ in buildGoModule {
>  
>    postInstall = ''
>      wrapProgram $out/bin/owncast \
> -      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
> +      --prefix PATH : ${lib.makeBinPath [ bash which ffmpeg ]}

We could instead just patch https://github.com/owncast/owncast/blob/66fa8866f6b7f25d7c8da0f0d20c564d463626cb/utils/utils.go#L225C6-L225C25 to return the absolute path of your ffmpeg
