From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:15:56 +0000
Message-ID: <229035.rc1181156916@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181156916
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/tpm.py b/nixos/lib/test-driver/test_driver/tpm.py
> @@ -0,0 +1,54 @@
> [...]
> +                "--tpmstate",
> +                f"dir={self.state_dir.name}",
> +                "--ctrl",
> +                f"type=unixio,path={self.tpm_socket_path}",
> +                "--tpm2",
> +            ]
> +        )
> +

I'd poll for `self.tpm_socket_path` to appear for one or two seconds. Just to make sure we don't hand that over to qemu before it's ready.
