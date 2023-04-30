From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:45:05 +0000
Message-ID: <229035.rc1181159103@nixpkgs.nixlore.dev>
In-Reply-To: <229035.rc1181156916@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.rc1181156916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181159103
X-GitHub-Login: ElvishJerricco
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

`swtpm` does have a `--daemon` flag. I wonder if it does that correctly, where the parent process only exits successfully once it knows the child is running and ready for use. If so, rather than polling, and rather than the little `0.2` second timeout below, we could just use `--daemon` and wait for a successful exit code from the parent.
