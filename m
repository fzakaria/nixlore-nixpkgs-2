From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sun, 16 Aug 2020 18:54:11 +0000
Message-ID: <94892.rc471145949@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467304673@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467304673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r471145949
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> [...]
> +    sha256 = {
> +      x86_64-darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
> +      x86_64-linux = "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
> +    }.${system} or throwSystem;
> +
> +in
> +
> +assert !acceptLicense -> throw ''

I'm fine with this change. Could you explain how passing `joypixels.override { acceptLicense = true; }` differs from specifying it in the overlay like this `super.callPackage joypixels/default.nix { acceptLicense = true; };`.

I expected the overlay to work the same way an override would so I didn't stumble on this.
