From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: init at 0.6.6
Date: Mon, 16 Nov 2020 19:47:12 +0000
Message-ID: <102497.rc524529510@nixpkgs.nixlore.dev>
In-Reply-To: <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
References: <102497@nixpkgs.nixlore.dev> <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102497#discussion_r524529510
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in appimageTools.wrapType2 {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +
> +    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop

```suggestion
    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
```
