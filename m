From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 11 Sep 2021 04:19:32 +0000
Message-ID: <128749.c917336576@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-917336576
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka @happysalada 

> ```
> nodePackages.fetchNodeModules {
>   src = fetchFromGitHub {
>     owner = "nttgin";
>     repo = "BGPalerter";
>     rev = "v1.28.1";
>     sha256 = "sha256-Y0atkJfZxjUOGPQ3goXS/YD5SsX9ZjpbM0Nc5IuaFP4=";
>   };
> 
>   makeTarball = false;
>   exposeBin = true;
>   sha256 = "sha256-UJuev/bqTTWjsrWiFWCSWZBlFxfaZH0X6IiQypbT+04=";
> }
> ```

Thank you for testing! Looks like we have some reproducibility issue happening here. Could you upload the NARs and tars (for `makeTarball = true`) along with the expressions that you have?

> could you give more detail on the bug you are encountering ?
> I've tried building this inside of nixpkgs, and I couldn't see anything out of the ordinary, inside the result I have

Curiously, I still can't manage to build with `makeTarball = false` and `exposeBin = true`. This is very, very weird:

```
$ nix-build test.nix
this derivation will be built:
  /nix/store/3k8fd2hrbynplnkjyq97a79mxmbnk6sk-source-node_modules.drv
building '/nix/store/3k8fd2hrbynplnkjyq97a79mxmbnk6sk-source-node_modules.drv'...
unpacking sources
unpacking source archive /nix/store/1cl0ph8bybbk8gpiaxwrrzkhp99vymhc-source
source root is source
patching sources
building
Running npm ci --no-update-notifier  --ignore-scripts --production
added 204 packages in 1.62sactTree: sill extract rxjs@6.6.7 extracted to /build/bm
installing
Exposing executables
- bunyan
- fast-file-logger
- js-yaml
- mime
- mkdirp
- ncp
- node-gyp-build
- node-gyp-build-optional
- node-gyp-build-test
- report-latency
- rimraf
- semver
- sshpk-conv
- sshpk-sign
- sshpk-verify
- uuid
/nix/store/7k43ld2z0jbiglhrw3c18s7y0vgqv6d7-source-node_modules
$ ls -lah result
lrwxrwxrwx 1 zhaofeng users 63 Sep 10 21:14 result -> /nix/store/7k43ld2z0jbiglhrw3c18s7y0vgqv6d7-source-node_modules
$ ls -lah result/
ls: cannot access 'result/': No such file or directory
$ ls /nix/store/7k43ld2z0jbiglhrw3c18s7y0vgqv6d7-source-node_modules
ls: cannot access '/nix/store/7k43ld2z0jbiglhrw3c18s7y0vgqv6d7-source-node_modules': No such file or directory
$ nix --version
nix (Nix) 2.4pre20210802_47e96bb
```
