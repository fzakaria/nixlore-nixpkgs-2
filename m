From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Tue, 05 Oct 2021 19:44:26 +0000
Message-ID: <126713.rc722598672@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc692995272@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc692995272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r722598672
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -245,110 +229,252 @@ def _perform_ocr_on_screenshot(
> [...]
> +        # TODO: qemu script already catpures this env variable, legacy?
> +        qemu_opts += " " + os.environ.get("QEMU_OPTS", "")
> +
> +        return (
> +            f"{self._cmd}"
> +            f" -monitor unix:{monitor_socket_path}"
> +            f" -chardev socket,id=shell,path={shell_socket_path}"
> +            f"{display_opts}"

Nowhere! but they have been restored when i run all NixOS tests.
