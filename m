From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Package nvidia-bug-report.sh
Date: Wed, 27 Jul 2022 14:29:45 +0000
Message-ID: <172739.rc931136962@nixpkgs.nixlore.dev>
In-Reply-To: <172739.patch.1f2535dcd872@nixpkgs.nixlore.dev>
References: <172739@nixpkgs.nixlore.dev> <172739.patch.1f2535dcd872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172739#discussion_r931136962
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -191,8 +191,10 @@ installPhase() {
> [...]
>              fi
>          done
> -        # FIXME: needs PATH and other fixes
> -        # install -Dm755 nvidia-bug-report.sh $bin/bin/nvidia-bug-report.sh
> +        substituteInPlace nvidia-bug-report.sh \
> +          --replace /bin/grep grep \
> +          --replace /bin/ls ls
> +        install -Dm755 nvidia-bug-report.sh $bin/bin/nvidia-bug-report.sh

could we maybe add a call to `wrapProgram` here to ensure these (and other tools) are actually available at runtime?
