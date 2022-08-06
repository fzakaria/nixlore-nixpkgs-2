From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 17:09:40 +0000
Message-ID: <185427.rc939551913@nixpkgs.nixlore.dev>
In-Reply-To: <185427.patch.712af312579d@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.patch.712af312579d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939551913
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "cinny-desktop";
> +  version = "2.0.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cinnyapp/cinny-desktop/releases/download/v${version}/cinny_${version}_amd64.deb";

Have you considered building it from source instead of repackaging a deb? It would be preferable to do so for Nixpkgs. If you still want to use debs, you must add this
```nix
sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
to `meta`.
