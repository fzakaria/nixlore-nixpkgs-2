From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 16:10:40 +0000
Message-ID: <248147.rc1288843113@nixpkgs.nixlore.dev>
In-Reply-To: <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev> <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#discussion_r1288843113
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    python3.pkgs.pygobject3
> +  ];
> +
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    wrapGAppsHook
> +  ];
> +  doCheck = false;

I think for the Python package sets, it's desired to add a comment stating the reason why the default-enabled tests are manually disabled. See the Python section of the manual for examples:
![image](https://github.com/NixOS/nixpkgs/assets/23431373/8d66ae59-5a13-4a5b-878b-8106eece0fef)
![image](https://github.com/NixOS/nixpkgs/assets/23431373/f7559e8f-d2db-441d-a4eb-e223a630c975)

Please add such a comment.
