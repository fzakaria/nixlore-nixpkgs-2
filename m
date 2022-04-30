From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 07:26:21 +0000
Message-ID: <168826.rc862322475@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r862322475
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/bootrom-visionfive/default.nix b/pkgs/misc/bootrom-visionfive/default.nix
> @@ -0,0 +1,29 @@
> +{ runCommand
> +, buildPackages
> +, opensbi ? null
> +}:
> +
> +runCommand "bootrom-visionfive" {
> +  nativeBuildInputs = with buildPackages; [ xxd ];
> +  buildInputs = [ opensbi ];

No need to add it as a buildInput.
