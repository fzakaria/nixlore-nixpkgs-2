From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 0.3.0
Date: Tue, 30 May 2023 16:29:07 +0000
Message-ID: <235020.rc1210534048@nixpkgs.nixlore.dev>
In-Reply-To: <235020.patch.f8c233783458@nixpkgs.nixlore.dev>
References: <235020@nixpkgs.nixlore.dev> <235020.patch.f8c233783458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235020#discussion_r1210534048
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sleek/default.nix b/pkgs/development/tools/database/sleek/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  # 0.3.0 has been tagged before the actual Cargo.lock bump, resulting in an inconsitent lock file.
> +  # To work around this, the Cargo.lock below is from the commit right after the tag:
> +  # https://github.com/nrempel/sleek/commit/18c5457a813a16e3eebfc1c6f512131e6e8daa02
> +  postPatch = ''
> +    ln -s --force ${./Cargo.lock} Cargo.lock
> +  '';

Oh lol hi!
That's a version of my comment from https://github.com/NixOS/nixpkgs/blob/8a307766007b3d904793657ae408b43927d13fff/pkgs/servers/ldap/lldap/default.nix#L52-L54 :sweat_smile: 

Nothing to suggest, it just made me smile :))

Seems reasonable, similar to `lldap`. Let's just hope it can be removed next release!
