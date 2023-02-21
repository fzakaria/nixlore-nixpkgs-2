From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 21 Feb 2023 08:18:33 +0000
Message-ID: <217249.rc1112704640@nixpkgs.nixlore.dev>
In-Reply-To: <217249.patch.68cd5bdc83d0@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.patch.68cd5bdc83d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112704640
X-GitHub-Login: software-artificer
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

I assume we care about ACL and kmod in stage1, but I am not sure about the PAM stack. Can it be dropped?
