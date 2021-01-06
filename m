From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-docker: 2.0.3 -> 2.5.0
Date: Wed, 06 Jan 2021 20:36:13 +0000
Message-ID: <108607.rc552949215@nixpkgs.nixlore.dev>
In-Reply-To: <108607.patch.6468f2cb69c5@nixpkgs.nixlore.dev>
References: <108607@nixpkgs.nixlore.dev> <108607.patch.6468f2cb69c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108607#discussion_r552949215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -1,47 +1,63 @@
> [...]
> +    src = "${fetchFromGitHub {
> +      owner = "NVIDIA";
> +      repo = "nvidia-container-runtime";
> +      rev = "v${version}";
> +      sha256 = "095mks0r4079vawi50pk4zb5jk0g6s9idg2s1w55a0d27jkknldr";
> +    }}/src";
> +    preBuild = "go mod init main";
> +    nativeBuildInputs = [ git ];

```suggestion
```

buildGoModule should already contain git.
