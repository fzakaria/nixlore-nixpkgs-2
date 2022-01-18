From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysides: new package for darwin
Date: Tue, 18 Jan 2022 22:59:30 +0000
Message-ID: <155053.rc787218058@nixpkgs.nixlore.dev>
In-Reply-To: <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
References: <155053@nixpkgs.nixlore.dev> <155053.patch.243eab4832a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155053#discussion_r787218058
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mysides/default.nix b/pkgs/os-specific/darwin/mysides/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    7z x $src
> +    bsdtar -xf Payload~
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 usr/local/bin/mysides -t $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    install -Dm755 usr/local/bin/mysides -t $out/bin

    runHook postInstall
  '';
```
This should also be done for the other phase, so that users when they overlay can expect all phases to be run
