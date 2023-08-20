From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 17:11:54 +0000
Message-ID: <241474.rc1299409803@nixpkgs.nixlore.dev>
In-Reply-To: <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev> <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#discussion_r1299409803
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rm -r $out/usr
> +    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "The 3d printing slicer by Flashforge";
> +    homepage = "https://www.flashforge.com/download-center/63";
> +    license = licenses.unfree;

You can specify `mainProgram = "FlashPrint";` so that when running with `nix run .#flashprint` it will know which binary to run.
