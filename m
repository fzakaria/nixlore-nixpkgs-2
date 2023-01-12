From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Thu, 12 Jan 2023 23:25:29 +0000
Message-ID: <210190.rc1068766685@nixpkgs.nixlore.dev>
In-Reply-To: <210190.patch.4ed5e94f9d38@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.patch.4ed5e94f9d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1068766685
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zram-generator/default.nix b/pkgs/tools/system/zram-generator/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-n+ZOWU+sPq9DcHgzQWTxxfMmiz239qdetXypqdy33cM=";
> +  };
> +
> +  # RFE: Include Cargo.lock in sources
> +  # https://github.com/systemd/zram-generator/issues/65
> +  patches = [ ./cargo.patch ];

It's probably better to define a prePatch/postPatch (whichever is recommended...) that copies Cargo.lock as a text file from here, rather than defining it as a patch. It's easier to read IMO :)
