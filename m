From: "jdupak" <jdupak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Mon, 07 Mar 2022 17:25:54 +0000
Message-ID: <163128.c1060937476@nixpkgs.nixlore.dev>
In-Reply-To: <163128@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#issuecomment-1060937476
X-GitHub-Login: jdupak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See the few in-line comments below.
> 
> Another minor thing (for the upstream project) is to specify full paths in the `.desktop` file. For the `Exec=` line it would be perhaps something like this:
> 
> ```
> Exec=@CMAKE_INSTALL_PREFIX@/bin/@MAIN_PROJECT_NAME_LOWER@_gui
> ```

@wentasah Why is that? I just went to `~/nix-profile/share/applications` and `/usr/share/applications and most files use just bare command. (alacritty, libreoffice, calibre, cantata, code, clion, obs, ocular, pavucontrol...).

Also, the suggested solution is problematic as .desktop file is generated at configure time and the install prefix is usually passed in the install phase. I don't know any reasonable way to do this generation at the install time.
