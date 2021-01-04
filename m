From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 04 Jan 2021 06:55:46 +0000
Message-ID: <108366.rc551143225@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r551143225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accountsservice/0.6.42.nix b/pkgs/development/libraries/accountsservice/0.6.42.nix
> @@ -0,0 +1,69 @@
> [...]
> +                     "--localstatedir=/var" ];
> +  prePatch = ''
> +    substituteInPlace src/daemon.c --replace '"/usr/sbin/useradd"' '"${shadow}/bin/useradd"' \
> +                                   --replace '"/usr/sbin/userdel"' '"${shadow}/bin/userdel"'
> +    substituteInPlace src/user.c   --replace '"/usr/sbin/usermod"' '"${shadow}/bin/usermod"' \
> +                                   --replace '"/usr/bin/chage"' '"${shadow}/bin/chage"' \
> +                                   --replace '"/usr/bin/passwd"' '"${shadow}/bin/passwd"' \
> +                                   --replace '"/bin/cat"' '"${coreutils}/bin/cat"'

```suggestion
      --replace '"/usr/bin/chage"' '"${shadow}/bin/chage"' \
      --replace '"/usr/bin/passwd"' '"${shadow}/bin/passwd"' \
      --replace '"/bin/cat"' '"${coreutils}/bin/cat"'
```
