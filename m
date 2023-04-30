From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:12:37 +0000
Message-ID: <229035.rc1181156655@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181156655
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -35,31 +46,44 @@ class Driver:
> [...]
>          tmp_dir = get_tmp_dir()
>  
>          with rootlog.nested("start all VLans"):
>              vlans = list(set(vlans))
>              self.vlans = [VLan(nr, tmp_dir) for nr in vlans]
>  
> +        with rootlog.nested("start all TPMs"):
> +            self.tpms = {

```suggestion
            self.tpm_instances = {
```
