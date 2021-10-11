From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swtpm not in PATH for libvirtd
Date: Mon, 11 Oct 2021 05:49:15 +0000
Message-ID: <141224.c939700842@nixpkgs.nixlore.dev>
In-Reply-To: <141224@nixpkgs.nixlore.dev>
References: <141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141224#issuecomment-939700842
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with 
```nix
OVMF-secureBoot-TPM = pkgs.OVMF-secureBoot.overrideAttrs (oldAttrs: rec {
    buildFlags = oldAttrs.buildFlags ++ [
      "-D TPM_ENABLE"
      "-D TPM2_ENABLE"
      "-D TPM2_CONFIG_ENABLE"
    ];
  });
  ```
  and qemuOvmf's behavior manually replicated, I now have a VM that passes the windows 11 check (secureboot+TPM2)
