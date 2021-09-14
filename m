From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Tue, 14 Sep 2021 04:23:22 +0000
Message-ID: <91380.rc707898022@nixpkgs.nixlore.dev>
In-Reply-To: <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
References: <91380@nixpkgs.nixlore.dev> <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380#discussion_r707898022
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsprofiler/default.nix b/pkgs/development/python-modules/tlsprofiler/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  # Tests require Docker to set up web servers which serve a specific profile
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ requests cryptography nasslTlsprofiler sslyzeTlsprofiler ];
> +
> +  # Also make `run.py` available as `tlsprofiler` application
> +  postInstall = ''
> +    sed -i '1s|^|#!/usr/bin/env python3\n|' run.py

Why is this necessary?
