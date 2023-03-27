From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Mon, 27 Mar 2023 18:42:38 +0000
Message-ID: <215905.rc1149660722@nixpkgs.nixlore.dev>
In-Reply-To: <215905.rc1131161967@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.rc1131161967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1149660722
X-GitHub-Login: filips123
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

It's because I don't want to update the `version` in `Cargo.toml` every time before I release a new version. So, `Cargo.toml` in the repository only sets `version = "0.0.0"` and the actual version is then automatically set when building and releasing the package (in GitHub Actions for the official packages and here for Nix package).
