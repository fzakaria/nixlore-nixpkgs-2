From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Fri, 22 Sep 2023 00:48:07 +0000
Message-ID: <231384.rc1333744396@nixpkgs.nixlore.dev>
In-Reply-To: <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1333744396
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # Some of the tests are impure and rely on files in /etc/tailord
> +  doCheck = false;
> +
> +  cargoHash = "sha256-cmsHigW19LKT9Z0AVhmXKyB+Rzr++rG37UhkYxGaKTk=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/dbus-1/system.d
> +    cp ${src}/tailord/com.tux.Tailor.conf $out/share/dbus-1/system.d

```suggestion
    install -Dm444 tailord/com.tux.Tailor.conf -t $out/share/dbus-1/system.d
```
