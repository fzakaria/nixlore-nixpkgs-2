From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Mon, 09 Oct 2023 20:59:05 +0000
Message-ID: <259395.rc1350782961@nixpkgs.nixlore.dev>
In-Reply-To: <259395@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#discussion_r1350782961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gtimelog/default.nix b/pkgs/applications/office/gtimelog/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pygobject3
> +  ];
> +  checkInputs = with python3Packages; [
> +    freezegun
> +  ];
> +
> +  checkPhase = ''
> +    substituteInPlace runtests --replace "/usr/bin/env python3" "${python3Packages.python.interpreter}"

We should use patchShebang here
