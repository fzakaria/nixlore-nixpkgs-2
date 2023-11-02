From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Thu, 02 Nov 2023 01:45:11 +0000
Message-ID: <259855.rc1379492764@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1379096683@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1379096683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1379492764
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      libXxf86vm
> +    ];
> +
> +  desktopItem = makeDesktopItem {
> +    categories = [ "Network" ];
> +    comment = "Your entire server infrastructure at your fingertips";
> +    desktopName = displayname;
> +    exec = "/opt/${pname}/cli/bin/xpipe open %U";

This approach makes the installation more encapsulated and I can install an xpipe package with multiple package managers on the same system without them interfering too much in the PATH. (I mainly do this for testing on my main Linux system that isn't nixos (yet))
