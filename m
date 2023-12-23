From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Sat, 23 Dec 2023 16:56:57 +0000
Message-ID: <164064.c1868330924@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1868330924
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed in [acde5fd](https://github.com/NixOS/nixpkgs/commit/acde5fd0270d8d9d4f5ffe6b7ddafeba9ac652f9).

Intel cpu graphics broke for me with Virtual manager....working fine up until now.

```
      qemu = {
        ovmf = {
          enable = true;
          #packages = [ pkgs.OVMFFull.fd ];
          packages = [ pkgs.OVMF.fd ];
        };
        swtpm.enable = true;
        runAsRoot = false;
      };
```
