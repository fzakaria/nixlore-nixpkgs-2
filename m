From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ydotool: minor fixes
Date: Mon, 28 Mar 2022 13:34:43 +0000
Message-ID: <166050.rc836436892@nixpkgs.nixlore.dev>
In-Reply-To: <166050.patch.67ba545c5726@nixpkgs.nixlore.dev>
References: <166050@nixpkgs.nixlore.dev> <166050.patch.67ba545c5726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166050#discussion_r836436892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/ydotool/default.nix b/pkgs/tools/wayland/ydotool/default.nix
> @@ -11,10 +11,12 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  postInstall = ''
> +    substituteInPlace ${placeholder "out"}/lib/systemd/user/ydotool.service \
> +      --replace /usr/bin/kill "${util-linux}/bin/kill"
> +  '';
>  
>    meta = with lib; {
>      inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/ReimuNotMoe/ydotool";
```
clickable links FTW
