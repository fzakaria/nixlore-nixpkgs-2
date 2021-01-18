From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init cog at 0.6.0
Date: Mon, 18 Jan 2021 18:43:45 +0000
Message-ID: <96140.rc559745478@nixpkgs.nixlore.dev>
In-Reply-To: <96140.patch.914de3a3ca9d@nixpkgs.nixlore.dev>
References: <96140@nixpkgs.nixlore.dev> <96140.patch.914de3a3ca9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96140#discussion_r559745478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cog/default.nix b/pkgs/development/web/cog/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  # not ideal, see https://github.com/WebPlatformForEmbedded/libwpe/issues/59
> +  preFixup = ''
> +    wrapProgram $out/bin/cog \
> +      --prefix LD_LIBRARY_PATH : ${libwpe-fdo}/lib
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
