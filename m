From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Mon, 05 Sep 2022 21:19:20 +0000
Message-ID: <189676.c1237463367@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1237463367
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To measure the impact on the initrd size, let's use the following simple expression:
```nix
let
  pkgs = import ./. {};
  nixos = pkgs.nixos {
    boot.initrd.systemd.enable = true;
  };
in nixos.config.system.build.initialRamdisk
```
<table>
    <thead>
        <tr>
            <th>tpm2-tss</th>
            <th>libfido2</th>
            <th>Size (bytes)</th>
            <th>Δ from baseline</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td colspan=2>Without added files</td>
            <td>10948957</td>
            <td>0</td>
        </tr>
        <tr>
            <td>Slim</td>
            <td>Slim</td>
            <td>13613312</td>
            <td>+2.5MiB</td>
        </tr>
        <tr>
            <td>Slim</td>
            <td>Full</td>
            <td>13760201</td>
            <td>+2.7MiB</td>
        </tr>
        <tr>
            <td>Full</td>
            <td>Slim</td>
            <td>13908566</td>
            <td>+2.8MiB</td>
        </tr>
        <tr>
            <td>Full</td>
            <td>Full</td>
            <td>14052514</td>
            <td>+3.0MiB</td>
        </tr>
    </tbody>
</table>

Note that the sizes here are after zstd compression. Including the percentage increases in the table would be misleading, because the baseline sizes in actual configs are larger due to the bundled kernel modules.
