From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Thu, 09 Mar 2023 03:19:04 +0000
Message-ID: <217249.rc1130358483@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112704640@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112704640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1130358483
X-GitHub-Login: ElvishJerricco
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

To be honest I'm not entirely sure. We shouldn't need PAM, as we don't include anything else related to PAM (for instance, the ssh module in #169116 has `UsePAM no`). I would wager that kmod is needed for `systemd-modules-load`, in which case yes that is a requirement for systemd stage 1. But I'm not sure about `withAcl`.
