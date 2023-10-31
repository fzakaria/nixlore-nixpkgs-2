From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 31 Oct 2023 22:04:44 +0000
Message-ID: <181866.rc1378207101@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1378130821@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1378130821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1378207101
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/faun/default.nix b/pkgs/development/libraries/audio/faun/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [
> +    libpulseaudio
> +    libvorbis
> +  ];
> +
> +  configurePhase = ''
> +    patchShebangs .

Unfortunately the standard configurePhase won't work here because it runs `./configure --prefix=$out` which this nonstandard `configure` doesn't like, it wants `./configure --prefix $out` (no equals) :man_shrugging: 
I'll add a comment about this.
