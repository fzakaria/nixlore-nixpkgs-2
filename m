From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: init at 4.4.5
Date: Tue, 26 Oct 2021 13:05:28 +0000
Message-ID: <142885.rc736517085@nixpkgs.nixlore.dev>
In-Reply-To: <142885.rc736338979@nixpkgs.nixlore.dev>
References: <142885@nixpkgs.nixlore.dev> <142885.rc736338979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142885#discussion_r736517085
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    dpkg-deb -x ${src} ./
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mv usr $out
> +    mv opt $out

Getting the following error:

```
> nix-build -A whalebird
these 2 derivations will be built:
  /nix/store/9zlaydgmipc8dvrhiy7iv05qqhq0whn3-Whalebird-4.4.5-linux-x64.deb.drv
  /nix/store/dv5xmwn288pk0vn30c71837pv503b78d-whalebird-4.4.5.drv
building '/nix/store/9zlaydgmipc8dvrhiy7iv05qqhq0whn3-Whalebird-4.4.5-linux-x64.deb.drv'...

trying https://github.com/h3poteto/whalebird-desktop/releases/download/4.4.5/Whalebird-4.4.5-linux-x64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   637  100   637    0     0   1527      0 --:--:-- --:--:-- --:--:--  1527
100 73.0M  100 73.0M    0     0  1177k      0  0:01:03  0:01:03 --:--:-- 1108k
building '/nix/store/dv5xmwn288pk0vn30c71837pv503b78d-whalebird-4.4.5.drv'...
unpacking sources
patching sources
glibPreInstallPhase
installing
mv: target '/nix/store/k3mbab7a1w5ink6jzdp85h27k3iip1w0-whalebird-4.4.5' is not a directory
error: builder for '/nix/store/dv5xmwn288pk0vn30c71837pv503b78d-whalebird-4.4.5.drv' failed with exit code 1;
       last 5 log lines:
       > unpacking sources
       > patching sources
       > glibPreInstallPhase
       > installing
       > mv: target '/nix/store/k3mbab7a1w5ink6jzdp85h27k3iip1w0-whalebird-4.4.5' is not a directory
       For full logs, run 'nix log /nix/store/dv5xmwn288pk0vn30c71837pv503b78d-whalebird-4.4.5.drv'.
```
