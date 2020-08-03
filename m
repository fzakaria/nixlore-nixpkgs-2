From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Mon, 03 Aug 2020 15:23:54 +0000
Message-ID: <94329.rc464485099@nixpkgs.nixlore.dev>
In-Reply-To: <94329.rc463709755@nixpkgs.nixlore.dev>
References: <94329@nixpkgs.nixlore.dev> <94329.rc463709755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329#discussion_r464485099
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/default.nix b/pkgs/misc/emulators/ryujinx/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      name = "nuget-${name}-${version}.nupkg";
> +      url = "https://www.nuget.org/api/v2/package/${name}/${version}";
> +      inherit sha256;
> +    };
> +  }
> +  );
> +
> +  patches = [ ./log.patch ]; # Without this, Ryujinx tries to write logs to the nix store. This patch makes it write to the directory Ryujinx is launched from.

Done :+1: 

On Linux, it now writes logs to `~/.config/Ryujinx/Logs/`, and on other platforms it should use the right directory as well. This directory is already used for stuff like config files.

I'm not very familiar with C#, so I've based this off of [this](https://github.com/Ryujinx/Ryujinx/blob/60db4c353099e8656a330ede03fdbe57a421fa47/Ryujinx.HLE/FileSystem/VirtualFileSystem.cs#L214).
