From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.4.53350.1027 -> 5.4.57862.0110
Date: Sun, 17 Jan 2021 18:10:07 +0000
Message-ID: <109602.rc559217434@nixpkgs.nixlore.dev>
In-Reply-To: <109602.patch.0c4d9566f189@nixpkgs.nixlore.dev>
References: <109602@nixpkgs.nixlore.dev> <109602.patch.0c4d9566f189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109602#discussion_r559217434
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -1,128 +1,119 @@
> [...]
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.libXfixes
> +    xorg.libXtst
> +  ] ++ lib.optional (pulseaudioSupport) libpulseaudio);
> +
> +in stdenv.mkDerivation {
> +  name = "zoom-${version}";

Why did you change
```nix
{
  pname = "zoom-us";
  inherit version;
}
```
to
```nix
{
  name = "zoom-${version}";
}
```
Just curious.
