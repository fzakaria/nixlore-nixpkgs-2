From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Package nvidia-bug-report.sh
Date: Wed, 27 Jul 2022 14:28:02 +0000
Message-ID: <172739.rc931134827@nixpkgs.nixlore.dev>
In-Reply-To: <172739.rc871747580@nixpkgs.nixlore.dev>
References: <172739@nixpkgs.nixlore.dev> <172739.rc871747580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172739#discussion_r931134827
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -191,8 +191,8 @@ installPhase() {
>                      --set-rpath $out/lib:$libPath $bin/bin/$i
>              fi
>          done
> -        # FIXME: needs PATH and other fixes
> -        # install -Dm755 nvidia-bug-report.sh $bin/bin/nvidia-bug-report.sh
> +        sed -E 's#/bin/grep#grep#' nvidia-bug-report.sh > nvidia-bug-report.sh.fixed
> +        install -Dm755 nvidia-bug-report.sh.fixed $bin/bin/nvidia-bug-report.sh

I agree that fixing all the relative calls could be a pain, but perhaps we could use `wrapProgram` and append the expected tools to `PATH` to ensure the dependencies are actually available at runtime (improving robustness without having to inject explicit paths everywhere)?
