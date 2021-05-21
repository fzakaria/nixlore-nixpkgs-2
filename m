From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: init at 2.3.13
Date: Fri, 21 May 2021 15:59:12 +0000
Message-ID: <122754.rc637034338@nixpkgs.nixlore.dev>
In-Reply-To: <122754.patch.3eb8ad227817@nixpkgs.nixlore.dev>
References: <122754@nixpkgs.nixlore.dev> <122754.patch.3eb8ad227817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122754#discussion_r637034338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/aruco.nix b/pkgs/applications/misc/opentrack/aruco.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/include/aruco
> +    make install
> +
> +    # copy headers required by main package
> +    cp $src/src/*.h $out/include/aruco
> +
> +    runHook postInstall
> +  '';

```suggestion
  preInstall = ''
    mkdir -p $out/include/aruco
  '';

  # copy headers required by main package
  postInstall = ''
    cp $src/src/*.h $out/include/aruco
  '';  
```
