From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Tue, 15 Dec 2020 12:01:07 +0000
Message-ID: <105674.rc543284172@nixpkgs.nixlore.dev>
In-Reply-To: <105674.rc534290822@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev> <105674.rc534290822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#discussion_r543284172
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-upstream/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  extraPkgs = pkgs : [];
> +
> +  profile = ''
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +  '';
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}

I don't really understand the proposed change here?

Currently `appimageTools.wrapType2` will drop a binary with the name of the package (including the version number) in `$out/bin`, this line currently just renames that to remove the version number. 

Your proposed change would be a noop.
