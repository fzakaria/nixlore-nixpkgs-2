From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:47:45 +0000
Message-ID: <108366.rc607377582@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.7c76ebcca5cb@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.7c76ebcca5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607377582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlcs/default.nix b/pkgs/tools/wayland/wlcs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ boost wayland gtest ];
> +
> +  postInstall = ''
> +    substituteInPlace $out/lib/pkgconfig/wlcs.pc \
> +      --replace "prefix}/$out" 'prefix}'
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
