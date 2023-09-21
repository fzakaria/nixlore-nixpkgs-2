From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: 3.1.23 -> 3.2.5
Date: Thu, 21 Sep 2023 23:33:13 +0000
Message-ID: <207172.rc1333696606@nixpkgs.nixlore.dev>
In-Reply-To: <207172.patch.a12b4ec80eb6@nixpkgs.nixlore.dev>
References: <207172@nixpkgs.nixlore.dev> <207172.patch.a12b4ec80eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207172#discussion_r1333696606
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/at/default.nix b/pkgs/tools/system/at/default.nix
> @@ -5,22 +5,38 @@
> [...]
> +  postPatch = ''
> +    # Remove chown commands and setuid bit
> +    substituteInPlace Makefile.in \
> +      --replace '$(INSTALL) -o root -g root' '$(INSTALL)' \
> +      --replace '$(INSTALL) -d -o root -g root' '$(INSTALL) -d' \
> +      --replace '$(INSTALL) -g root -o root' '$(INSTALL)' \
> +      --replace '$(INSTALL) -g $(DAEMON_GROUPNAME) -o $(DAEMON_USERNAME)' '$(INSTALL)' \
> +      --replace '$(INSTALL) -o root -g $(DAEMON_GROUPNAME)' '$(INSTALL)' \

```suggestion
      --replace ' -o root ' ' ' \
      --replace ' -g root ' ' ' \
      --replace ' -o $(DAEMON_GROUPNAME) ' ' ' \
      --replace ' -g $(DAEMON_GROUPNAME) ' ' ' \
```
