From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Sat, 19 Aug 2023 02:20:28 +0000
Message-ID: <249268.rc1299014397@nixpkgs.nixlore.dev>
In-Reply-To: <249268.rc1295651841@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.rc1295651841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1299014397
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -23,7 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-oEgpav4oQ9Sld9PY4TsutS5xEnhQgOHnpQhDesRFTeQ=";
>    };
>  
> -  nativeBuildInputs = [ cmake ninja pkg-config wrapGAppsHook ];

I was previously running into this `remmina-file-wrapper` issue previously but I didn't debug it at the time and it stopped happening as I had since installed `remmina` into `PATH`. I've added a patch that fixes this issue and submitted it upstream:

https://gitlab.com/Remmina/Remmina/-/merge_requests/2525
