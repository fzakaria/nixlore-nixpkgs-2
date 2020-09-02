From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Wed, 02 Sep 2020 10:40:13 +0000
Message-ID: <96861.rc481972094@nixpkgs.nixlore.dev>
In-Reply-To: <96861.rc481143541@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.rc481143541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r481972094
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    repo = "xdm";
> +    rev = "7.2.11";
> +    sha256 = "1p2mzaaig7fxk3gsk7r5shl1hijfz6bjlhmkqxgipywr1q1f67fb"; 
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "xtreme-download-manager";
> +  version = "7.2.11";
> +  name = "${pname}-${version}";

I think it's because it needs to access the name variable in installPhase. But you're right, I've replaced all occurences of ${name} with ${pname}-${version} and removed this line.
