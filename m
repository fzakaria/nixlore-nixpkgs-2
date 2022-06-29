From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Wed, 29 Jun 2022 11:25:51 +0000
Message-ID: <173484.rc909513293@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r909513293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -36,18 +37,21 @@
>  
>  assert gtk2Support || gtk3Support;
>  
> -stdenv.mkDerivation rec {
> +let
> +  version = "1.9.1";

And maybe also get rid of the `with` statement below:

```suggestion
  version = "1.9.1";

  inherit (lib) optionals;
```
