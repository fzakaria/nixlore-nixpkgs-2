From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Thu, 09 Mar 2023 04:47:41 +0000
Message-ID: <217249.rc1130427002@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112704640@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112704640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1130427002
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

Thanks @ElvishJerricco!

If we aren't using PAM this early, I am happy to drop it and re-test relevant things.

ACL I think is needed. I am not deeply familiar with NixOS yet (I have just recently started playing around with it), but a lot of modern system use ACL to allow access to `/dev/dri/` device nodes, and that's something Plymouth for example takes advantage of IIRC.
