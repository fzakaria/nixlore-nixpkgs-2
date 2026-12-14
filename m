From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rublk: init at 0.2.19
Date: Mon, 14 Dec 2026 03:37:53 +0000
Message-ID: <601706.rc4908057380@nixpkgs.nixlore.dev>
In-Reply-To: <601706.rc4907992777@nixpkgs.nixlore.dev>
References: <601706@nixpkgs.nixlore.dev> <601706.rc4907992777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601706#discussion_r4908057380
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rublk/package.nix b/pkgs/by-name/ru/rublk/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [ libgcc ];
> +
> +  runtimeDependencies = [ ocl-icd ];

`dlopen`ed -- it depends on [`opencl3`](https://crates.io/crates/opencl3) which ends up calling dlopen
