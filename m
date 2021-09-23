From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel configuration change request: `CONFIG_DEBUG_INFO_BTF`
Date: Thu, 23 Sep 2021 12:25:09 +0000
Message-ID: <139152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139152
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTF type information is necessary for BPF CO-RE (Compile Once - Run Everywhere) functionality. This is useful for bcc/bpftrace and effectively necessary for sound (development and) deployment strategies of BPF programs.

As per https://github.com/libbpf/libbpf this is enabled on 

> *    Fedora 31+
> *    RHEL 8.2+
> *    OpenSUSE Tumbleweed (in the next release, as of 2020-06-04)
> *    Arch Linux (from kernel 5.7.1.arch1-1)
> *    Manjaro (from kernel 5.4 if compiled after 2021-06-18)
> *    Ubuntu 20.10
> *    Debian 11 (amd64/arm6)

I have been enabling this locally using 

```nix
  nixpkgs.config.packageOverrides = pkgs: {
    linux_5_13 = (pkgs.linux_5_13.overrideDerivation (drv: {
      buildInputs = (drv.buildInputs or [ ]) ++ [ pkgs.python3 pkgs.zlib.dev pkgs.pahole ];
      postPatch = drv.postPatch + ''
        patchShebangs scripts/bpf_doc.py
      '';
    })).override {
      features.debug = true; # Needed for DEBUG_INFO only
      extraConfig = ''
        DEBUG_INFO_BTF y
      '';
    };
  };
```

... but I'm not sure if really is appropriately elegant way of doing this. Thus I'm filing this as bug rather than a pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139152
