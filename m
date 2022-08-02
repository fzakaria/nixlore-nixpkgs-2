From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Tue, 02 Aug 2022 14:45:02 +0000
Message-ID: <184488.rc935687851@nixpkgs.nixlore.dev>
In-Reply-To: <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev> <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#discussion_r935687851
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    "-DUSE_SYSTEM_CURL=ON"
> +    "-DUSE_SYSTEM_FMT=ON"
> +    "-DUSE_SYSTEM_LLVM=ON"
> +    "-DUSE_SYSTEM_NLOHMANN_JSON=ON"
> +    "-DUSE_SYSTEM_YARA=ON"
> +  ];
> +
> +  # for reasons unknown, the built-in plugin isn't found unless made available under $out/bin


Please check the source [here](https://github.com/WerWolv/ImHex/blob/f1c61f44c607c28e12bb70c6a27059ed388514d8/lib/libimhex/source/helpers/fs.cpp#L291) which shows the reason. I think we should patch or make a pr to let add the share dir into default because plugins are better put there instead of bin, IMO.
