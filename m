From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Sat, 22 Aug 2020 11:44:30 +0000
Message-ID: <89186.rc475082101@nixpkgs.nixlore.dev>
In-Reply-To: <89186.patch.559a45c128b6@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.patch.559a45c128b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r475082101
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ashuffle/default.nix b/pkgs/applications/audio/ashuffle/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +  nativeBuildInputs = [ cmake pkg-config meson ninja ];
> +  buildInputs = [ mpd_clientlib ];
> +
> +  mesonFlags = [
> +    "--buildtype=release"
> +  ];

```suggestion
```

Any reason to override the default flags used by Nix? We should probably stick to `plain` (which is the default), unless there is a good reason to do otherwise.
