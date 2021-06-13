From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g203-led: init at 20210508-git
Date: Sun, 13 Jun 2021 18:46:28 +0000
Message-ID: <126729.rc650562878@nixpkgs.nixlore.dev>
In-Reply-To: <126729.patch.eacb00cf2ee0@nixpkgs.nixlore.dev>
References: <126729@nixpkgs.nixlore.dev> <126729.patch.eacb00cf2ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126729#discussion_r650562878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/g203-led/default.nix b/pkgs/tools/misc/g203-led/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +  doBuild = false;
> +  installPhase = ''
> +    runHook preInstall
> +    install -D g203-led.py $out/bin/g203-led
> +    runHook postInstall
> +  '';
> +  meta = with lib; {

```suggestion
  };

  buildInputs = [
    (python3.withPackages (ps: with ps; [
      pyusb
    ]))
  ];

  postPatch = ''
    patchShebangs g203-led.py
  '';

  doBuild = false;

  installPhase = ''
    runHook preInstall
    install -D g203-led.py $out/bin/g203-led
    runHook postInstall
  '';

  meta = with lib; {
```
