From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 09 Dec 2020 19:27:09 +0000
Message-ID: <106465.rc539584360@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r539584360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    for f in GPClient/GPClient.pro \
> +             GPClient/com.yuezk.qt.gpclient.desktop \
> +             GPService/GPService.pro \
> +             GPService/dbus/com.yuezk.qt.GPService.service \
> +             GPService/systemd/gpservice.service; do
> +        substituteInPlace $f --replace /usr $out;
> +        substituteInPlace $f --replace /etc $out/lib;
> +    done;

```suggestion
    for f in GPClient/GPClient.pro \
      GPClient/com.yuezk.qt.gpclient.desktop \
      GPService/GPService.pro \
      GPService/dbus/com.yuezk.qt.GPService.service \
      GPService/systemd/gpservice.service; do
        substituteInPlace $f --replace /usr $out;
        substituteInPlace $f --replace /etc $out/lib;
    done;
```
