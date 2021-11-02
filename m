From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: init at 0.0.1
Date: Tue, 02 Nov 2021 10:06:30 +0000
Message-ID: <144078.rc740904570@nixpkgs.nixlore.dev>
In-Reply-To: <144078.rc740269055@nixpkgs.nixlore.dev>
References: <144078@nixpkgs.nixlore.dev> <144078.rc740269055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144078#discussion_r740904570
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    libpthreadstubs
> +    libxkbcommon
> +    libselinux
> +    libsepol
> +    util-linux
> +  ];
> +
> +  doCheck = false; # Test fails

Normally, you would just set `doCheck = true` and it would look for a `check` and a `test` make target and build whichever one it finds. If the test make target is called something else, you'd set `checkTarget` to its name. In this case there doesn't seem to be one, though (at least I can't find one). It looks like the necessary makefiles were removed when they switched to cmake and no alternative was put in place. It should be fine to just remove the line.
