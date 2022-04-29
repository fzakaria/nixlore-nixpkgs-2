From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keep-presence: init at 1.0.5
Date: Fri, 29 Apr 2022 15:47:29 +0000
Message-ID: <163469.rc861930852@nixpkgs.nixlore.dev>
In-Reply-To: <163469.patch.f8599664f0d9@nixpkgs.nixlore.dev>
References: <163469@nixpkgs.nixlore.dev> <163469.patch.f8599664f0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163469#discussion_r861930852
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/keep-presence/default.nix b/pkgs/tools/misc/keep-presence/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +      propagatedBuildInputs = with pythonPkgs; [ setuptools pynput ];
> +
> +      doCheck = false;
> +
> +      postInstall = ''
> +        mv -v $out/bin/keep-presence.py $out/bin/keep-presence
> +        patchShebangs $out/bin/keep-presence

I would expect shebangs to be taken care automatically, but I could be wrong.
