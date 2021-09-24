From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-notify: init at 1.2.1
Date: Fri, 24 Sep 2021 16:20:25 +0000
Message-ID: <139335.rc715746080@nixpkgs.nixlore.dev>
In-Reply-To: <139335.patch.37ec684a5c01@nixpkgs.nixlore.dev>
References: <139335@nixpkgs.nixlore.dev> <139335.patch.37ec684a5c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139335#discussion_r715746080
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/psi-notify/default.nix b/pkgs/applications/misc/psi-notify/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildPhase = ''
> +    make
> +  '';
> +  installPhase = ''
> +    install -D psi-notify $out/bin/psi-notify
> +    substituteInPlace psi-notify.service --replace psi-notify $out/bin/psi-notify
> +    install -D psi-notify.service $out/share/systemd/user/psi-notify.service
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D psi-notify $out/bin/psi-notify
    substituteInPlace psi-notify.service --replace psi-notify $out/bin/psi-notify
    install -D psi-notify.service $out/share/systemd/user/psi-notify.service
    runHook postInstall
  '';
```
