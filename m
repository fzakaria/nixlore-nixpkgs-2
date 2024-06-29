From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebro: init at 0.11.0
Date: Sat, 29 Jun 2024 03:48:17 +0000
Message-ID: <221238.rc1659515725@nixpkgs.nixlore.dev>
In-Reply-To: <221238.r2149231635@nixpkgs.nixlore.dev>
References: <221238@nixpkgs.nixlore.dev> <221238.r2149231635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221238#discussion_r1659515725
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cerebro/default.nix b/pkgs/applications/misc/cerebro/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postFixup = ''
> +    makeWrapper ${electron_21}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/share/${pname}/resources/app.asar \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc libsecret ]}" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
