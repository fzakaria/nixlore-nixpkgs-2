From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `openjdk17` FTBFS on WSL2 specifically
Date: Fri, 02 Dec 2022 17:46:11 +0000
Message-ID: <204152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204152
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > checking for greadlink... [not found]
       > checking for readlink... /nix/store/a7gvj343m05j2s32xcnwr35v31ynlypr-coreutils-9.1/bin/readlink
       > checking for cygpath... [not found]
       > checking for wslpath... [not found]
       > checking for lsb_release... [not found]
       > checking for cmd.exe... [not found]
       > checking for cmp... /nix/store/j9p3g8472iijd50vhdprx0nmk2fqn5gv-diffutils-3.8/bin/cmp
       > checking for uniq... /nix/store/a7gvj343m05j2s32xcnwr35v31ynlypr-coreutils-9.1/bin/uniq
       > checking build system type... x86_64-pc-wsl
       > checking host system type... x86_64-pc-wsl
       > checking target system type... x86_64-pc-wsl
       > checking openjdk-build os-cpu... windows-x86_64
       > checking openjdk-target os-cpu... windows-x86_64
       > checking compilation type... native
       > checking Windows environment type... wsl1
       > configure: error: Incorrect wsl1 installation. Neither cygpath nor wslpath was found
       > configure exiting with result code 1
```

They're trying to be smart: https://github.com/openjdk/jdk17u-dev/blob/da6fca4d78465625775f7b384ba752185694f699/make/autoconf/build-aux/config.guess#L59

We should probably patch that check out, but maybe people with actual Java experience will have better ideas.

@edwtjo @asbachb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204152
