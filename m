From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kn: init at 0.26.0
Date: Sun, 17 Oct 2021 01:07:01 +0000
Message-ID: <141928.rc730334459@nixpkgs.nixlore.dev>
In-Reply-To: <141928.patch.3575f790b295@nixpkgs.nixlore.dev>
References: <141928@nixpkgs.nixlore.dev> <141928.patch.3575f790b295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141928#discussion_r730334459
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kn/default.nix b/pkgs/applications/networking/cluster/kn/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/kn version | grep ${version} > /dev/null
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];

usually `nativeBuildInputs` goes above and `installCheck` stuff goes below `postInstall`
