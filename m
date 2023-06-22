From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flaca: init at 2.2.1
Date: Thu, 22 Jun 2023 17:13:54 +0000
Message-ID: <239210.rc1238818915@nixpkgs.nixlore.dev>
In-Reply-To: <239210.patch.3d9ecdd65d9f@nixpkgs.nixlore.dev>
References: <239210@nixpkgs.nixlore.dev> <239210.patch.3d9ecdd65d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239210#discussion_r1238818915
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/flaca/default.nix b/pkgs/applications/graphics/flaca/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoLock.lockFile = ./Cargo.lock;
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = with lib; {
> +    description = "A CLI tool to losslessly compress JPEG and PNG images";
> +    longDescription = "A CLI tool for x86-64 Linux machines that simplifies the task of maximally, losslessly compressing JPEG and PNG images for use in production web environments";

I am honestly a bit confused why upstream is so focused on the `x86-64 Linux` wording.
I've tested it on `aarch64-linux` with a random `.png` and it seems to work great.

Ehh whatever. Not suggesting a change. Just wanted to note that.
