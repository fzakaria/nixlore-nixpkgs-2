From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mat2: Init at 0.12.0
Date: Sun, 21 Feb 2021 04:02:11 +0000
Message-ID: <112413.rc579746112@nixpkgs.nixlore.dev>
In-Reply-To: <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev> <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413#discussion_r579746112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  # Ensures mat2 is executed with the right interpreter.
> +  patchPhase = "patchShebangs ./mat2";
> +
> +  # TODO: Figure out why the testsuite fails with bwrap present
> +  checkInputs = [ exiftool ffmpeg ];
> +  preCheck = "python3 ./mat2 --check-dependencies";

```suggestion

  preCheck = ''
    python3 ./mat2 --check-dependencies
  '';
```
