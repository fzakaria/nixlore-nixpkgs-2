From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:53:44 +0000
Message-ID: <104849.rc559749290@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.132496ec8d89@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.132496ec8d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lhasa/default.nix b/pkgs/tools/compression/lhasa/default.nix
> @@ -1,21 +1,24 @@
> [...]
>    src = fetchurl {
> -    url = "https://soulsphere.org/projects/lhasa/lhasa-0.3.1.tar.gz";
> +    url = "https://soulsphere.org/projects/lhasa/lhasa-${version}.tar.gz";
>      sha256 = "092zi9av18ma20c6h9448k0bapvx2plnp292741dvfd9hmgqxc1z";
>    };
> -  meta = {
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
