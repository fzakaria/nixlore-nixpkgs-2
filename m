From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] grap: init at 1.3.1
Date: Tue, 23 Feb 2021 14:51:29 +0000
Message-ID: <114129.rc581101153@nixpkgs.nixlore.dev>
In-Reply-To: <114129.patch.0823920c207b@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev> <114129.patch.0823920c207b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129#discussion_r581101153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cd build;
> +    cmake -DCMAKE_INSTALL_PREFIX=$prefix -DPYTHON_SITE_DIR=$out/${python3.sitePackages} ../src
> +  '';
> +
> +  patchPhase = ''
> +    substituteInPlace src/tools/grap-match/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
> +    substituteInPlace src/tools/grap/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace src/tools/grap-match/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
    substituteInPlace src/tools/grap/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
  '';

```
