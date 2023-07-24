From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Mon, 24 Jul 2023 19:28:58 +0000
Message-ID: <241989.rc1272665639@nixpkgs.nixlore.dev>
In-Reply-To: <241989.r1544121190@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.r1544121190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1272665639
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackass/default.nix b/pkgs/applications/audio/jackass/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    cp -r ${vst-sdk}/VST2_SDK/{public.sdk,pluginterfaces} vstsdk2.4
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals enableJackAssWine64 [ wine64 ];
> +
> +  makeFlags = [ "linux" ] ++ lib.optionals enableJackAssWine64 [ "wine64" ];
> +
> +  installPhase = ''

Missing hooks in `installPhase`.
