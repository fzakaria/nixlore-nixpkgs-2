From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Package nvidia-bug-report.sh
Date: Fri, 13 May 2022 15:31:32 +0000
Message-ID: <172739.rc872523390@nixpkgs.nixlore.dev>
In-Reply-To: <172739.patch.1f2535dcd872@nixpkgs.nixlore.dev>
References: <172739@nixpkgs.nixlore.dev> <172739.patch.1f2535dcd872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172739#discussion_r872523390
X-GitHub-Login: SuperSandro2000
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
> +        substituteInPlace nvidia-bug-report.sh --replace /bin/grep grep --replace /bin/ls ls

```suggestion
        substituteInPlace nvidia-bug-report.sh \
          --replace /bin/grep grep \
          --replace /bin/ls ls
```
