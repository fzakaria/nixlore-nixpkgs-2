From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd-notification: init at 0.8.7
Date: Thu, 22 Jun 2023 20:44:42 +0000
Message-ID: <239104.rc1239013878@nixpkgs.nixlore.dev>
In-Reply-To: <239104.rc1238882337@nixpkgs.nixlore.dev>
References: <239104@nixpkgs.nixlore.dev> <239104.rc1238882337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239104#discussion_r1239013878
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-notification/default.nix b/pkgs/tools/audio/mpd-notification/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +   installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv mpd-notification $out/bin
> +
> +    mkdir -p $out/lib/systemd/user
> +    cp systemd/mpd-notification.service $out/lib/systemd/user

What is the issue? the path in `ExecStart=` can easily be patched with something like 
```nix
postPatch = ''
   substituteInPlace systemd/mpd-notification.service --replace /usr $out
 '';
```
The "unrelated" units in `After=` should not cause any issues -- this just means that if systemd starts these units, they will be ordered before `mpd-notification`. This does not declare a dependency.
