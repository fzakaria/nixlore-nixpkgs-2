From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps4: Init at 4.0.4
Date: Fri, 06 Oct 2023 12:04:26 +0000
Message-ID: <256065.rc1348632217@nixpkgs.nixlore.dev>
In-Reply-To: <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
References: <256065@nixpkgs.nixlore.dev> <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256065#discussion_r1348632217
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/4.nix b/pkgs/os-specific/linux/procps-ng/4.nix
> @@ -0,0 +1,60 @@
> [...]
> +    sha256 = "sha256-IocNb+skeK22F85PCaeHrdry0mDFqKp7F9iJqWLF5C4=";
> +  };
> +
> +  buildInputs = [ ncurses ]
> +    ++ lib.optional withSystemd systemd;
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  makeFlags = [ "usrbin_execdir=$(out)/bin" ]

```suggestion
  makeFlags = [ "usrbin_execdir=${placeholder "out"}/bin" ]
```
