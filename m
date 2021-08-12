From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Thu, 12 Aug 2021 09:43:26 +0000
Message-ID: <131564.rc687556929@nixpkgs.nixlore.dev>
In-Reply-To: <131564.patch.2b5ccab7d8e3@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.patch.2b5ccab7d8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r687556929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/1.11.x.nix b/pkgs/development/libraries/ogre/1.11.x.nix
> @@ -0,0 +1,45 @@
> [...]
> +   ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit;
> +
> +  meta = {
> +    description = "A 3D engine";
> +    homepage = "https://www.ogre3d.org/";
> +    maintainers = [ lib.maintainers.raskin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.mit;

```suggestion
  meta = with lib; {
    description = "A 3D engine";
    homepage = "https://www.ogre3d.org/";
    maintainers = [ maintainers.raskin ];
    platforms = platforms.linux;
    license = licenses.mit;
```
Also please only add yourself as a maintainer.
