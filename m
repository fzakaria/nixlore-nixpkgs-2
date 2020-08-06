From: "TYsewyn" <TYsewyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spring Boot CLI is not able to install extensions
Date: Thu, 06 Aug 2020 09:46:21 +0000
Message-ID: <94778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94778
X-GitHub-Login: TYsewyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing the `spring-boot-cli` package I'm not able to add extensions to it.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i spring-boot-cli`
2. `spring install org.springframework.cloud:spring-cloud-cli:2.2.2.RELEASE`

After step 2 you'll get an output like this:
```bash
$ spring install org.springframework.cloud:spring-cloud-cli:2.2.2-RELEASE
Failed to create ext directory /nix/store/aafmpnf62158grs412cjzzsg66nd95xx-spring-boot-cli-2.3.1/lib/ext
```

**Expected behavior**
Expected to have the extension to Spring Boot CLI installed.

**Additional context**
Manually creating the `ext` directory using `sudo` solves the problem.

**Notify maintainers**
@moaxcp 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-1023-aws, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(ubuntu): `"nixpkgs-20.09pre237131.2d6cbbe4627"`
 - nixpkgs: `/home/ubuntu/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94778
