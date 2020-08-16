From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sun, 16 Aug 2020 19:12:38 +0000
Message-ID: <94892.rc471147630@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467304673@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467304673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r471147630
X-GitHub-Login: jtojnar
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

`makeOverridable` checks the type of the package expression after passing the original arguments:

https://github.com/NixOS/nixpkgs/blob/11af562a96f22dde27d20dc23604bde43964dd2b/lib/customisation.nix#L67-L81

so if the assertion fails you are out of luck.

If you pass the `acceptLicense = true` to the original arguments, then it cannot complain.
