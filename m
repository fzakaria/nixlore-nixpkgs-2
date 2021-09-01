From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: init at 0.0.10
Date: Wed, 01 Sep 2021 08:20:40 +0000
Message-ID: <136326.rc699990518@nixpkgs.nixlore.dev>
In-Reply-To: <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev> <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326#discussion_r699990518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  buildInputs = deps;
> +
> +  preBuild = ''
> +    substituteInPlace scripts/build.sh \
> +      --replace "bash" "sh"
> +    makeFlagsArray+=(HOME=$TMP)
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace scripts/build.sh \
      --replace "bash" "sh"
  '';

  makeFlags = [ "HOME=$TMP" ];
```
