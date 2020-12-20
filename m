From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: init at 5.4.4
Date: Sun, 20 Dec 2020 19:15:48 +0000
Message-ID: <96046.rc546417050@nixpkgs.nixlore.dev>
In-Reply-To: <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
References: <96046@nixpkgs.nixlore.dev> <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96046#discussion_r546417050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "5.4.4";
> +  pname = "keystore-explorer";
> +  src = fetchzip {
> +    url = "https://github.com/kaikramer/keystore-explorer/releases/download/v${version}/kse-544.zip";
> +    sha256 = "01kpa8g6p6vcqq9y70w5bm8jbw4kp55pbywj2zrhgjibrhgjqi0b";
> +  };
> +
> +  buildInputs = [ kseJdk ];

Technically you don't even need it here as it's going to get referenced properly in `$out/bin/` anyway.
