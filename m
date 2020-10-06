From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: init at 1.6.1
Date: Tue, 06 Oct 2020 19:53:32 +0000
Message-ID: <93226.rc500557256@nixpkgs.nixlore.dev>
In-Reply-To: <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
References: <93226@nixpkgs.nixlore.dev> <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93226#discussion_r500557256
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ++ optionals enableExiv2 [ pkgs.exiv2 ]
> +  ++ optionals enableInotifyTools [ pkgs.inotify-tools ]
> +  ++ optionals enableFFmpegThumbnailer [ pkgs.ffmpegthumbnailer ];
> +
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://docs.gerbera.io/;
> +    repositories.git = "https://github.com/gerbera/gerbera";

I think you can just remove it. People can always use `pkg.src.homepage` if they need this information.
