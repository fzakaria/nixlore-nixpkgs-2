From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openambit: init at 0.5
Date: Mon, 17 Aug 2020 20:01:51 +0000
Message-ID: <95706.rc471743845@nixpkgs.nixlore.dev>
In-Reply-To: <95706.patch.fa2c4ffc2689@nixpkgs.nixlore.dev>
References: <95706@nixpkgs.nixlore.dev> <95706.patch.fa2c4ffc2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95706#discussion_r471743845
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openambit/default.nix b/pkgs/applications/misc/openambit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openambitproject";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1074kvkamwnlkwdajsw1799wddcfkjh2ay6l842r0s4cvrxrai85";
> +  };
> +
> +  nativeBuildInputs = [ cmake makeWrapper qttools wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ cmake qttools  ];
```
Not necessary if use qt5's mkDerivation. See https://nixos.org/nixpkgs/manual/#sec-language-qt
