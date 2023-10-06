From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heimdal (cross-compilation)
Date: Fri, 06 Oct 2023 21:30:18 +0000
Message-ID: <259461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259461
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *heimdal* for any cross platform, e.g. aarch64-linux

### Build log

1.
```
/nix/store/iipxk03rab2vagl196i084b4918a65pn-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: ./.libs/libroken.so: undefined reference to `crypt'
```
2.
```
asn1_compile --one-code-file --preserve-binary=TBSCertificate --preserve-binary=TBSCRLCertList --preserve-binary=Name --sequence=GeneralNames --sequence=Extensions --sequence=CRLDistributionPoints ./rfc2459.asn1 rfc2459_asn1 || (rm -f rfc2459_asn1_files ; exit 1)
/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash: line 1: asn1_compile: command not found
```
3.
```
/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash: line 5: no: command not found
/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash: line 5: no: command not found
compile_et hx509_err.et
make  all-am
make[3]: Entering directory '/build/source/lib/hx509'
  GEN    hx509-protos.h
updating hx509-protos.h
  GEN    hx509-private.h
updating hx509-private.h
make[3]: *** No rule to make target 'slc', needed by 'hxtool-commands.h'.  Stop.
```
### Additional context

There's a bunch of stuff that's going on here. First, heimdal is missing libxcrypt in buildInputs, which is easy enough to fix. However afterwards, you hit https://github.com/heimdal/heimdal/issues/1162. It seems like this package already has code partially in place to work around this, namely installing the codegen tools into the lib output, but it isn't actually used anywhere when cross-compiling. Adding the native heimdal.lib to nativeBuildInputs gets past the second error (though I'm not sure it's the correct way to handle it looking at how https://github.com/heimdal/heimdal/issues/1162 says asn_compile needs to be aware of the target ABI). After that, you hit the third error.

### Notify maintainers

@lopsided98

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.11 (Tapir), 23.11.20231005.9aae4ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259461
