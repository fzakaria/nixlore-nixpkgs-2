From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-secrets: 3.5.0 -> 3.6.1
Date: Mon, 12 Apr 2021 20:17:43 +0000
Message-ID: <119257.c818156188@nixpkgs.nixlore.dev>
In-Reply-To: <119257@nixpkgs.nixlore.dev>
References: <119257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119257#issuecomment-818156188
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we put both `sops` and `vault` on the path. https://github.com/NixOS/nixpkgs/pull/119257/files#diff-05f1a0bd934c27dd089ac475ae27b937349735c7740a2aafff294189848f63c6R32
```
$ nix-build https://github.com/NixOS/nixpkgs/tarball/pull/119257/head -A kubernetes-helmPlugins.helm-secrets
/nix/store/cxn01dzksd4qp5snr2c1r9hl5razynbl-helm-secrets-3.6.1
```
`tree /nix/store/cxn01dzksd4qp5snr2c1r9hl5razynbl-helm-secrets-3.6.1`
```
/nix/store/cxn01dzksd4qp5snr2c1r9hl5razynbl-helm-secrets-3.6.1
└── helm-secrets
    ├── plugin.yaml
    └── scripts
        ├── commands
        │   ├── clean.sh
        │   ├── dec.sh
        │   ├── downloader.sh
        │   ├── edit.sh
        │   ├── enc.sh
        │   ├── helm.sh
        │   ├── help.sh
        │   └── view.sh
        ├── drivers
        │   ├── _custom.sh
        │   ├── noop.sh
        │   ├── sops.sh
        │   └── vault.sh
        ├── lib
        │   ├── common.sh
        │   ├── file
        │   │   ├── custom.sh
        │   │   ├── helm-values-getter
        │   │   │   ├── Chart.yaml
        │   │   │   ├── templates
        │   │   │   │   └── values.yaml
        │   │   │   └── values.yaml
        │   │   ├── http.sh
        │   │   └── local.sh
        │   ├── file.sh
        │   └── http.sh
        ├── run.sh
        └── wrapper
            ├── run.cmd
            └── sh.cmd

9 directories, 25 files
```
