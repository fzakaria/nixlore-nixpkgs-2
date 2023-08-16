From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server,gns3-gui: 2.2.35.1 -> 2.2.42
Date: Wed, 16 Aug 2023 11:41:43 +0000
Message-ID: <220547.rc1295768479@nixpkgs.nixlore.dev>
In-Reply-To: <220547.patch.517c188a2c87@nixpkgs.nixlore.dev>
References: <220547@nixpkgs.nixlore.dev> <220547.patch.517c188a2c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220547#discussion_r1295768479
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
> @@ -33,25 +32,24 @@ python3.pkgs.buildPythonPackage rec {
> [...]
> -  '';
> -
> -  postPatch = ''
> -    substituteInPlace requirements.txt \
> -      --replace "psutil==" "psutil>=" \
> -      --replace "jsonschema>=4.17.0,<4.18" "jsonschema" \
> -      --replace "sentry-sdk==1.10.1,<1.11" "sentry-sdk"
> +    wrapQtApp "$out/bin/gns3"

Could you double check whether that's necessary? I thought wrapQtAppsHook would take care of this automatically, but I could be wrong here.
