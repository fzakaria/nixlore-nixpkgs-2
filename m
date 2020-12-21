From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Mon, 21 Dec 2020 16:51:18 +0000
Message-ID: <106599.rc546815312@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r546815312
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21360,14 +21331,7 @@ in
> [...]
> -    gnuradio = gnuradio3_7Minimal;
> -    # Use the same gnuradio for gr-osmosdr as well
> -    gr-osmosdr = gr-osmosdr.override {
> -      gnuradio = gnuradio3_7Minimal;
> -      pythonSupport = false;
> -    };
> -  };
> +  gqrx = gnuradioMinimal.callPackage ../applications/radio/gqrx { };

I think we should avoid using the `callPackage` from another scope, and instead pass in that scope.
