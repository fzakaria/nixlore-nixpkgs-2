From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 21 Feb 2023 11:25:56 +0000
Message-ID: <217249.rc1112926261@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112704640@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112704640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112926261
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26722,13 +26727,17 @@ with pkgs;
>    };
>    systemdStage1 = systemdMinimal.override {
>      pname = "systemd-stage-1";
> +    withAcl = true;
>      withCryptsetup = true;
>      withFido2 = true;
> +    withKmod = true;
> +    withPam = true;

I'm not sure. It's probably needed to `ssh` in (?), as well as to enter the root password in case there was an error? @ElvishJerricco, any thoughts?
