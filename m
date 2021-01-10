From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcem: init at 17
Date: Sun, 10 Jan 2021 06:44:49 +0000
Message-ID: <108907.rc554520760@nixpkgs.nixlore.dev>
In-Reply-To: <108907.patch.f34f9aa38fe3@nixpkgs.nixlore.dev>
References: <108907@nixpkgs.nixlore.dev> <108907.patch.f34f9aa38fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108907#discussion_r554520760
X-GitHub-Login: SuperSandro2000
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

```suggestion
  configureFlags = [ "--enable-release-build" "--enable-networking" ]
```

Not sure why we want this flag.
