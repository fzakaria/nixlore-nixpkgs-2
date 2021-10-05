From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Tue, 05 Oct 2021 19:33:59 +0000
Message-ID: <126713.rc722589327@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc720677601@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc720677601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r722589327
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -242,113 +229,257 @@ def _perform_ocr_on_screenshot(
> [...]
> +        self.shared_dir.mkdir(mode=0o700, exist_ok=True)
> +
> +        self.state_dir = self.tmp_dir / f"vm-state-{self.name}"
> +        self.monitor_path = self.state_dir / "monitor"
> +        self.shell_path = self.state_dir / "shell"
> +        if (not self.keep_vm_state) and self.state_dir.exists():
> +            shutil.rmtree(self.state_dir)
> +            rootlog.info(f"    -> delete state @ {self.state_dir}")

Fixed.
