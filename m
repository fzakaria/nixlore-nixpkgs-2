From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Thu, 11 Nov 2021 09:51:15 +0000
Message-ID: <126990.c966160695@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-966160695
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome to have this merged! Thanks a lot @sbellem and @arcz.

I wonder a bit about the directory structure. The resulting derivation is organized as follows:

```shell
# nix build 'github:nixos/nixpkgs/c5ed8beb478a8ca035f033f659b60c89500a3034#sgx-sdk'
# tree -L 2 result/
result/
└── sgxsdk
    ├── bin
    ├── buildenv.mk
    ├── environment
    ├── include
    ├── lib64
    ├── licenses
    ├── pkgconfig
    ├── SampleCode
    ├── sdk_libs
    └── uninstall.sh
```

Assuming that I want to create a Nix derivation which leverages the `sgx-sdk` as a build input, [Nix won't be able to add the respective paths to the build environment](https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks). One always has to `source ${pkgs.sgx-sdk}/sgxsdk/environment` in the downstream derivation.

I'd propose to alter the directory structure of the output derivation to what Nix expects. To keep compatibility to SGX documentation and examples, we could still add some symlinks.

For [`yaxitech/nix-linux-sgx`](https://github.com/yaxitech/nix-linux-sgx/), we created [this structure](https://gist.github.com/veehaitch/32b90fcd860d16c7666d60cb7c33ca74).

- [ ] Fix `pkg-config` paths which currently assume that the SGX SDK is available at `/opt/intel/sgxsdk`. 
- [ ] Eliminate the parent directory `sgxsdk`
- [ ] [`move-lib64.sh`](https://nixos.org/manual/nixpkgs/stable/#move-lib64.sh)
