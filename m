From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Mon, 20 Jul 2020 15:35:05 +0000
Message-ID: <93480.rc457500684@nixpkgs.nixlore.dev>
In-Reply-To: <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457500684
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  vendorSha256 = "1f585ql8qj8jryrv4bx7hdisssfspk3axx5qp0crfd57p893w5qh";
> +
> +  preBuild = ''
> +    pushd ./librnnoise_ladspa  
> +    cmake  . -DBUILD_VST_PLUGIN=OFF -DBUILD_LV2_PLUGIN=OFF -DBUILD_LADSPA_PLUGIN=O 
> +    make
> +    popd

I think it would be nicer to add https://github.com/werman/noise-suppression-for-voice/ as a separate derivation and link/build against that. That library also seems to be quite popular and can be used with PulseAudio.
