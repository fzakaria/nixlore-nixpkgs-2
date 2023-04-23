From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: init at 0.3.5
Date: Sun, 23 Apr 2023 21:22:56 +0000
Message-ID: <226032.rc1174654488@nixpkgs.nixlore.dev>
In-Reply-To: <226032.rc1173158399@nixpkgs.nixlore.dev>
References: <226032@nixpkgs.nixlore.dev> <226032.rc1173158399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226032#discussion_r1174654488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-ktop/default.nix b/pkgs/applications/networking/cluster/kubectl-ktop/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${version}"
> +    "-X github.com/vladimirvivien/ktop/buildinfo.GitSHA=${src.rev}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/ktop $out/bin/kubectl-ktop
> +  '';
> +

Then we should create a symlink because it is confusing if upstream docs no longer apply.
