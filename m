From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Tue, 10 Oct 2023 08:21:21 +0000
Message-ID: <259395.rc1351846477@nixpkgs.nixlore.dev>
In-Reply-To: <259395.rc1350782961@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev> <259395.rc1350782961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#discussion_r1351846477
X-GitHub-Login: nixdrin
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

Fixed, thanks for the hint :)
