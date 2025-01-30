From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Thu, 30 Jan 2025 05:08:49 +0000
Message-ID: <244121.rc1935012046@nixpkgs.nixlore.dev>
In-Reply-To: <244121.rc1934903519@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.rc1934903519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1935012046
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      pynacl
> +      ffmpeg
> +    ];
> +
> +  postPatch =
> +    ''
> +      substituteInPlace "disnake/opus.py" \
> +        --replace-fail "ctypes.util.find_library("opus")" "'${libopus}/lib/libopus.so.0'"

Decided to move the top part into `withVoice` to hopefully reduce dependencies, also fixed the shell quoting issue
