From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcem: init at 17
Date: Sun, 10 Jan 2021 09:20:58 +0000
Message-ID: <108907.rc554536838@nixpkgs.nixlore.dev>
In-Reply-To: <108907.rc554520760@nixpkgs.nixlore.dev>
References: <108907@nixpkgs.nixlore.dev> <108907.rc554520760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108907#discussion_r554536838
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcem/default.nix b/pkgs/misc/emulators/pcem/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchzip {
> +    url = "https://pcem-emulator.co.uk/files/PCemV${version}Linux.tar.gz";
> +    stripRoot = false;
> +    sha256 = "067pbnc15h6a4pnnym82klr1w8qwfm6p0pkx93gx06wvwqsxvbdv";
> +  };
> +
> +  configureFlags = [ "--enable-release-build" ]
> +    ++ optional withNetworking "--enable-networking"

This allows you to disable emulation of any network cards and the in-tree libslirp build. I know I wouldn't want to put any of these VMs on my network accidentally, and debated if this should be default true or default false.
