From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Tue, 03 Jan 2023 00:20:16 +0000
Message-ID: <208808.rc1060217424@nixpkgs.nixlore.dev>
In-Reply-To: <208808.patch.7576a5ba0786@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev> <208808.patch.7576a5ba0786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#discussion_r1060217424
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "shim";
> +  version = "15.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "rhboot";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-TRSpyZC4pt1wU3pxQ0WV6ARpPWPd3qwiJCtilzSLLXQ=";

You could just fetch the `gnu_efi_src` submodule here, instead of going through the pain of patching it into the source manually. Fetching it separately only makes sense when it can also build as a separate derivation.
