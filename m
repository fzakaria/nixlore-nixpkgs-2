From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move nixos test to installCheck
Date: Sun, 31 Oct 2021 22:12:04 +0000
Message-ID: <143687.rc739883268@nixpkgs.nixlore.dev>
In-Reply-To: <143687.patch.8b86f9816dd4@nixpkgs.nixlore.dev>
References: <143687@nixpkgs.nixlore.dev> <143687.patch.8b86f9816dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143687#discussion_r739883268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -138,6 +138,19 @@ _EOF
> [...]
> +    # Big Buck Bunny example, licensed under CC Attribution 3.0.
> +    testMkv = fetchurl {
> +      url = "https://github.com/Matroska-Org/matroska-test-files/blob/cf0792be144ac470c4b8052cfe19bb691993e3a2/test_files/test1.mkv?raw=true";
> +      sha256 = "1hfxbbgxwfkzv85pvpvx55a72qsd0hxjbm9hkl5r3590zw4s75h9";
> +    };
> +  in ''
> +    $out/bin/HandBrakeCLI -i ${testMkv} -o test.mp4 -e x264 -q 20 -B 160
> +    $out/bin/HandBrakeCLI -i ${testMkv} -o test.mkv -e x264 -q 20 -B 160

Maybe check if the output files are created?
