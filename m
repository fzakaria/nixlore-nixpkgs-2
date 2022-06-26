From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 26 Jun 2022 17:11:13 +0000
Message-ID: <179112.rc906847671@nixpkgs.nixlore.dev>
In-Reply-To: <179112.rc906803707@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.rc906803707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r906847671
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -av . $out
> +    ln -s $out/usr/bin/bananaplus $out/bin/

If I try that, I get a popup with the following error:
```
"/nix/store/...-banana-accounting-10.0.12/Lang/"
Language directory not found.
Reinstall the program.
```
If you really think it's worth the effort, then I can try to look at other approaches to moving it, beyond the naive one, but given that Nix creates a bazillion links in everything it does, I don't quite see what the point would be of trying to avoid one more link.

In the meantime I've noticed that (regardless of whether `bin/bananaplus` is moved or linked to `$out/bin/`) the log says
```
2022-06-26 19:06:00.098	Start	BananaPlus 100012-220223; Linux NixOS 22.05 (Quokka) Linux; NixOS 22.05 (Quokka); en_GB; Qt5.15.8
2022-06-26 19:06:00.180	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.180	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.180	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.180	Warning	QNetworkReplyImplPrivate::error: Internal problem, this method must only be called once.
2022-06-26 19:06:00.180	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.180	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.180	Debug	"templateslist" "TLS initialization failed"
2022-06-26 19:06:00.185	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.185	Debug	"news" "TLS initialization failed"
2022-06-26 19:06:00.189	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.189	Debug	"highlights" "TLS initialization failed"
2022-06-26 19:06:00.194	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.194	Debug	"bananaapps" "TLS initialization failed"
2022-06-26 19:06:00.220	Warning	QSslSocket::connectToHostEncrypted: TLS initialization failed
2022-06-26 19:06:00.220	Debug	"news" "TLS initialization failed"
2022-06-26 19:06:02.122	Stop	
```
Any ideas what to do about this?
