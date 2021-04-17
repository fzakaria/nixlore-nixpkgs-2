From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Sat, 17 Apr 2021 17:34:44 +0000
Message-ID: <106465.rc615281625@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r615281625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  patchPhase = ''
> +    for f in GPClient/GPClient.pro \
> +      GPClient/com.yuezk.qt.gpclient.desktop \
> +      GPService/GPService.pro \
> +      GPService/dbus/com.yuezk.qt.GPService.service \
> +      GPService/systemd/gpservice.service; do
> +        substituteInPlace $f --replace /usr $out;
> +        substituteInPlace $f --replace /etc $out/lib;

```suggestion
        substituteInPlace $f \ 
          --replace /usr $out \
          --replace /etc $out/lib;
```
