From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: init at 0.101
Date: Fri, 26 Feb 2021 17:20:33 +0000
Message-ID: <114285.rc583794979@nixpkgs.nixlore.dev>
In-Reply-To: <114285.patch.a3666f508f17@nixpkgs.nixlore.dev>
References: <114285@nixpkgs.nixlore.dev> <114285.patch.a3666f508f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114285#discussion_r583794979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/netplan/default.nix b/pkgs/tools/admin/netplan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    (python3.withPackages (p: with p; [ pyyaml netifaces ]))
> +    libuuid
> +    bash-completion
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace netplan/cli/utils.py --replace "/lib/netplan/generate" "$out/lib/netplan/generate"
> +    substituteInPlace netplan/cli/utils.py --replace "ctypes.util.find_library('netplan')" "\"$out/lib/libnetplan.so\""

These two can be combined
