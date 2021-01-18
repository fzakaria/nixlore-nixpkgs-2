From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineapple: init at 1174
Date: Mon, 18 Jan 2021 00:31:46 +0000
Message-ID: <99656.rc559264177@nixpkgs.nixlore.dev>
In-Reply-To: <99656.patch.289c8e503842@nixpkgs.nixlore.dev>
References: <99656@nixpkgs.nixlore.dev> <99656.patch.289c8e503842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99656#discussion_r559264177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pineapple/default.nix b/pkgs/misc/emulators/pineapple/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/yuzu
> +    install -m 444 -D ${appimageContents}/yuzu.desktop $out/share/applications/yuzu.desktop
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
