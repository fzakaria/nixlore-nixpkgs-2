From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plumed: init at 2.8.2
Date: Thu, 16 Mar 2023 13:25:55 +0000
Message-ID: <221301.rc1138660651@nixpkgs.nixlore.dev>
In-Reply-To: <221301.rc1138631908@nixpkgs.nixlore.dev>
References: <221301@nixpkgs.nixlore.dev> <221301.rc1138631908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221301#discussion_r1138660651
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/plumed/default.nix b/pkgs/development/libraries/science/chemistry/plumed/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "plumed";
> +    repo = "plumed2";
> +    rev = "v${version}";
> +    hash = "sha256-ugYhJq8KFjT8rkAOX/yZ9IlEklXCwRxKH49REd2QN9E=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs .

To shorten the build time. `patchShebangs` is rather expensive shell code.
