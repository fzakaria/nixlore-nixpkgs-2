From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Mon, 27 Mar 2023 15:11:14 +0000
Message-ID: <215905.rc1149401307@nixpkgs.nixlore.dev>
In-Reply-To: <215905.rc1131161967@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.rc1131161967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1149401307
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cargoSha256 = "sha256-BHEFBrDrSZv9Bwl4q+MQA1BAoaJOxsNc/IK6ygrjwVY=";
> +
> +    doCheck = false;
> +
> +    nativeBuildInputs = [ pkg-config installShellFiles ];
> +    buildInputs = [ openssl.dev openssl ];
> +
> +    preConfigure = ''

`buildRustPackage` take the `Cargo.lock` from upstream, so the problem is there?
