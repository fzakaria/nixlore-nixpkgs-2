From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-validity: init at 0.12
Date: Mon, 09 May 2022 15:16:08 +0000
Message-ID: <158169.rc868130503@nixpkgs.nixlore.dev>
In-Reply-To: <158169.patch.0dacc85a5d7e@nixpkgs.nixlore.dev>
References: <158169@nixpkgs.nixlore.dev> <158169.patch.0dacc85a5d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158169#discussion_r868130503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/python-validity/default.nix b/pkgs/tools/security/python-validity/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postInstall = ''
> +    install -D -m 644 debian/python3-validity.service \
> +      $out/lib/systemd/system/python3-validity.service
> +    substituteInPlace $out/lib/python-validity/dbus-service \
> +      --replace /usr/share/python-validity/backoff /tmp/backoff
> +    substituteInPlace $out/${python3.sitePackages}/validitysensor/sensor.py \
> +      --replace /usr/share/python-validity/calib-data.bin /tmp/calib-data.bin

tmp is not persistent. Not sure if this is what we want here.
