From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tere: init at 1.1.0
Date: Sun, 24 Jul 2022 03:54:37 +0000
Message-ID: <182654.rc928191702@nixpkgs.nixlore.dev>
In-Reply-To: <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
References: <182654@nixpkgs.nixlore.dev> <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182654#discussion_r928191702
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    version = commonMeta.version;
> +
> +    src = tereSrc;
> +    cargoSha256 = "gAq9ULQ2YFPmn4IsHaYrC0L7NqbPUWqXSb45ZjlMXEs=";
> +
> +    # This test confirmed not working.
> +    # https://github.com/mgunyho/tere/issues/44
> +    cargoPatches = [ ./brokentest.patch ];

Instead of commenting everything out with // you can use /* at the beginning of the test, and at the end.
Or you can set `doCheck = false`, which will disable all tests.
