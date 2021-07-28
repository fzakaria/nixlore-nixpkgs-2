From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 07:31:46 +0000
Message-ID: <131674.rc678047366@nixpkgs.nixlore.dev>
In-Reply-To: <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678047366
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace ./QtScrcpy/main.cpp --replace "../../../third_party/adb/linux/adb" "${android-tools.out}/bin/adb"
> +    substituteInPlace ./QtScrcpy/main.cpp --replace "../../../third_party/scrcpy-server" "$out/scrcpy-server"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    pwd

Drop this perhaps?
