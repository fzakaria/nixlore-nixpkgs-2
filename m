From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: enable EFI variable reads at runtime
Date: Sun, 30 Apr 2023 02:54:38 +0000
Message-ID: <229027.rc1181155443@nixpkgs.nixlore.dev>
In-Reply-To: <229027.patch.f1aee66f92e2@nixpkgs.nixlore.dev>
References: <229027@nixpkgs.nixlore.dev> <229027.patch.f1aee66f92e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229027#discussion_r1181155443
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -1003,6 +1004,33 @@ def forward_port(self, host_port: int = 8080, guest_port: int = 80) -> None:
> [...]
> +    def read_efi_variable_from_sysfs(self, guid: str, variable_name: str) -> EfiVariable | None:
> +        """
> +        Read an EFI variable located in efivars sysfs if available.
> +        Returns None if the EFI variable does not exist.
> +        Raises an assertion error if we are not running under an UEFI environment.
> +        """
> +        assert self.running_under_uefi(), "This machine is not detected under an UEFI environment"
> +        rc, raw_attributes_and_value = self.execute(f"cat /sys/firmware/efi/efivars/{variable_name}-{guid}")

Technically `execute` would return `Tuple[int, str]` which makes `raw_attributes_and_value` a str, and doesn't convert to bytes directly.
What about:
```suggestion
        rc, raw_attributes_and_value = self.execute(f"base64 /sys/firmware/efi/efivars/{variable_name}-{guid}")
```

and later on a conversion back to bytes?
```python
   raw_attributes_and_value = base64.b64decode(raw_attributes_and_value)
```
