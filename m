From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Package nvidia-bug-report.sh
Date: Thu, 12 May 2022 19:40:13 +0000
Message-ID: <172739.rc871747580@nixpkgs.nixlore.dev>
In-Reply-To: <172739.patch.1f2535dcd872@nixpkgs.nixlore.dev>
References: <172739@nixpkgs.nixlore.dev> <172739.patch.1f2535dcd872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172739#discussion_r871747580
X-GitHub-Login: NickCao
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

```suggestion
        substituteInPlace nvidia-bug-report.sh --replace /bin/grep ${grep}/bin/grep
        install -Dm755 nvidia-bug-report.sh $bin/bin/nvidia-bug-report.sh
```
