From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karmor: init at 0.11.1
Date: Mon, 26 Dec 2022 21:01:40 +0000
Message-ID: <207794.rc1057344067@nixpkgs.nixlore.dev>
In-Reply-To: <207794.patch.667a135e4c77@nixpkgs.nixlore.dev>
References: <207794@nixpkgs.nixlore.dev> <207794.patch.667a135e4c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207794#discussion_r1057344067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/karmor/default.nix b/pkgs/applications/networking/cluster/karmor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [installShellFiles];
> +
> +  # integration tests require network access
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mv $out/bin/{${src.repo},${pname}}

```suggestion
    mv $out/bin/{kubearmor-client,karmor}
```
or maybe symlink it instead. Also below we should not substitute pname
