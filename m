From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Krita: 4.4.7 -> 4.4.8 + Add beta version 5.0.0-beta1
Date: Tue, 28 Sep 2021 20:52:37 +0000
Message-ID: <139476.rc717955093@nixpkgs.nixlore.dev>
In-Reply-To: <139476.patch.b20c9de95ff1@nixpkgs.nixlore.dev>
References: <139476@nixpkgs.nixlore.dev> <139476.patch.b20c9de95ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139476#discussion_r717955093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -6,15 +6,27 @@
> [...]
> +in with build; mkDerivation {
> +  inherit pname version;
>  
>    src = fetchurl {
> -    url = "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-I6fFxPRCcRU5dyFXZPvGvTb9MuGikrvTaGCXpp4LRRk=";
> +    url = "https://download.kde.org/${stable}/${pname}/${version}/${pname}-${version}.tar.gz";
> +    inherit sha256;

```suggestion
    inherit (build) sha256;
```
