From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Wed, 01 Dec 2021 17:29:03 +0000
Message-ID: <148026.rc760412909@nixpkgs.nixlore.dev>
In-Reply-To: <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev> <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#discussion_r760412909
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/athens/default.nix b/pkgs/applications/misc/athens/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "2.0.0-beta.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/athensresearch/athens/releases/download/v${version}/Athens-${version}.AppImage";
> +    name = "Athens-${version}.AppImage";
> +    sha256 = "sha256-2uw2ZGdUQLST+4fqDv/mrDKFuUhv543oZsDKkYFefrA=";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };

```suggestion
  appimageContents = appimageTools.extract { inherit pname version src; };
```
See https://github.com/NixOS/nixpkgs/blob/fd58133e8e526cf12cc2a8e23d22a1c81ce3f21b/pkgs/build-support/appimage/default.nix#L35-L38
