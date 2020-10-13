From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: add missing dependencies, fix bin paths
Date: Tue, 13 Oct 2020 14:08:51 +0000
Message-ID: <99667.rc503983119@nixpkgs.nixlore.dev>
In-Reply-To: <99667.patch.35e0d351136e@nixpkgs.nixlore.dev>
References: <99667@nixpkgs.nixlore.dev> <99667.patch.35e0d351136e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99667#discussion_r503983119
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -12,17 +12,24 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    setproctitle 
> +    setproctitle
>    ];
>  
>    doCheck = false; # There are no tests.
>  
> +  patchPhase = ''
> +    substituteInPlace caffeine/inhibitors.py --replace 'os.system("xset' 'os.system("${xset}/bin/xset'

```suggestion
    substituteInPlace caffeine/inhibitors.py \
      --replace 'os.system("xset"' 'os.system("${xset}/bin/xset"' \
      --replace 'os.system("xautolock"' 'os.system("${xautolock}/bin/xautolock"' \
      --replace 'os.system("pgrep"' 'os.system("${procps}/bin/pgrep"' \
      --replace 'os.system("xscreensaver-command"' 'os.system("${xscreensaver}/bin/xscreensaver-command"'
```
