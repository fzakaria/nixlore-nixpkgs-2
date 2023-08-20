From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 23:51:07 +0000
Message-ID: <241474.rc1299455735@nixpkgs.nixlore.dev>
In-Reply-To: <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev> <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#discussion_r1299455735
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/
> +    substituteInPlace $out/share/applications/FlashPrint5.desktop \
> +        --replace 'Exec=/usr/share/FlashPrint5/FlashPrint' 'Exec=FlashPrint'
> +
> +    runHook postInstall
> +  '';
> +
> +  mainProgram = "FlashPrint";

```suggestion
```

This should be placed inside `meta`
