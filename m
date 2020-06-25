From: "ConradMearns" <ConradMearns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obsidian: init at 0.7.3
Date: Thu, 25 Jun 2020 16:34:29 +0000
Message-ID: <91454.rc445689671@nixpkgs.nixlore.dev>
In-Reply-To: <91454.rc445675617@nixpkgs.nixlore.dev>
References: <91454@nixpkgs.nixlore.dev> <91454.rc445675617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91454#discussion_r445689671
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -19,6 +19,9 @@ appimageTools.wrapType2 rec {
>      export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
>    '';
>  
> +  # Strip version from binary name.
> +  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";

Found a good example in the notable package. Tested the fix on a seperate branch, got the expected name.
