From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 20:50:48 +0000
Message-ID: <241474.rc1299433284@nixpkgs.nixlore.dev>
In-Reply-To: <241474.rc1299407492@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev> <241474.rc1299407492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#discussion_r1299433284
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/bin
> +    dpkg -x $src $out
> +    mv $out/usr/* $out/
> +    rm -r $out/usr
> +    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/
> +  '';
> +
> +  meta = with lib; {

Yes, but it only you just wrote `with maintainers;` instead of `with lib.maintainers;`
I personally would just write out the whole expression, instead of using `with`, but I won't stop you, if you don't want to do that.
