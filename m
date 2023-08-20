From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: unpin and fix build dependencies
Date: Sun, 20 Aug 2023 01:14:58 +0000
Message-ID: <250124.rc1299285687@nixpkgs.nixlore.dev>
In-Reply-To: <250124.patch.3ad0a85922c2@nixpkgs.nixlore.dev>
References: <250124@nixpkgs.nixlore.dev> <250124.patch.3ad0a85922c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250124#discussion_r1299285687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
> @@ -32,13 +34,23 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # https://github.com/home-assistant/intents-package/pull/1
> +    (fetchpatch {
> +      name = "unpin-setuptools-dependency.patch";
> +      url = "https://github.com/home-assistant/intents-package/commit/fc03c1ec1001ba3b812f2eea670d1c447cf2acee.patch";
> +      hash = "sha256-kTu1+IwDrcdqelyK/vfhxw8MQBis5I1jag7YTytKQhs=";
> +    })
> +  ];

Good luck getting anything merged after having mentioned you require this for nixpkgs.
