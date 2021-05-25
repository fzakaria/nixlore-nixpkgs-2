From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh: Fix session management
Date: Tue, 25 May 2021 03:30:45 +0000
Message-ID: <124232.rc638426781@nixpkgs.nixlore.dev>
In-Reply-To: <124232.patch.f9a619ffb6e7@nixpkgs.nixlore.dev>
References: <124232@nixpkgs.nixlore.dev> <124232.patch.f9a619ffb6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124232#discussion_r638426781
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -36,9 +37,15 @@ let
>      sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
>    };
>  
> -  executable = writeText "phosh" ''
> +  executable = writeShellScript "phosh" ''

Actually, I would just get rid of this altogether.

Add one downstream patch for `--debug` (or maybe if it could be replaced by an environment variable, pass it to service), another one for the `XDG_DATA_DIRS` shenanigans, and finally one upstream patch that allows replacing the hardcoded FHS compositor path using a meson option (the bindir check will probably need to remain for development, though).
