From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requestly: init at 1.5.6
Date: Sun, 09 Jul 2023 15:18:50 +0000
Message-ID: <242276.rc1257500525@nixpkgs.nixlore.dev>
In-Reply-To: <242276.rc1257486236@nixpkgs.nixlore.dev>
References: <242276@nixpkgs.nixlore.dev> <242276.rc1257486236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242276#discussion_r1257500525
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/requestly/default.nix b/pkgs/tools/networking/requestly/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +
> +    install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications

Interesting, for me (NixOS x86_64-linux, nix 2.25.1) it is. 
```
# result/share/applications/requestly.desktop
[Desktop Entry]
Name=Requestly
Exec=AppRun --no-sandbox %U
Terminal=false
Type=Application
Icon=requestly
StartupWMClass=Requestly
X-AppImage-Version=1.5.6
Comment=Intercept & Modify HTTP Requests
MimeType=x-scheme-handler/requestly;
Categories=Development;
```
