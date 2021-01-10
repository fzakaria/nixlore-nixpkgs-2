From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcem: init at 17
Date: Sun, 10 Jan 2021 09:26:40 +0000
Message-ID: <108907.rc554537526@nixpkgs.nixlore.dev>
In-Reply-To: <108907.rc554520767@nixpkgs.nixlore.dev>
References: <108907@nixpkgs.nixlore.dev> <108907.rc554520767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108907#discussion_r554537526
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcem/default.nix b/pkgs/misc/emulators/pcem/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://pcem-emulator.co.uk/files/PCemV${version}Linux.tar.gz";
> +    stripRoot = false;
> +    sha256 = "067pbnc15h6a4pnnym82klr1w8qwfm6p0pkx93gx06wvwqsxvbdv";
> +  };
> +
> +  configureFlags = [ "--enable-release-build" ]
> +    ++ optional withNetworking "--enable-networking"
> +    ++ optional withALSA "--enable-alsa";

Since I'm only adding one element to the list, I prefer `optional` over `optionals`. I see it's widely used, and I don't see any documentation that says not to use it.
