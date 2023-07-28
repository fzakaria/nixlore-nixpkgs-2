From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.slack-bolt: fix build
Date: Fri, 28 Jul 2023 04:09:00 +0000
Message-ID: <245817.rc1277069334@nixpkgs.nixlore.dev>
In-Reply-To: <245817.rc1277059038@nixpkgs.nixlore.dev>
References: <245817@nixpkgs.nixlore.dev> <245817.rc1277059038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245817#discussion_r1277069334
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
> @@ -32,6 +32,11 @@ buildPythonPackage rec {
>      hash = "sha256-s9djd/MDNnyNkjkeApY6Fb1mhI6iop8RghaSJdi4eAs=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "pytest-runner==5.2" ""
> +  '';

Sandro told me to avoid branching patches as much as possible.
If it doesn't break darwin, I'll leave it as is.
