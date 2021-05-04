From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SUID sandbox helper breaks packages in Single User Installation
Date: Tue, 04 May 2021 13:30:17 +0000
Message-ID: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using Nix as "Single User Installation", the SUID sandbox helpers break packages, e.g. Chromium.

SUID sanbox helpers do not make any sense when using Nix as "Single User Installation", and should be fixed/ignored there.

Example:
```
$ chromium
...:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/jp4jzpbnbsyb748vrqqxablf9sgspr5q-chromium-90.0.4430.93-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.
Trace/breakpoint trap
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install Nix as "Single User Installation"
2. Install Chromium (nix-env -iA nixpkgs.chromium)
3. Try to start Chromium

**Notify maintainers**
@primeos @thefloweringash @bendlas 

**Metadata**

- system: `"x86_64-linux"`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.3.10`
- channels(user): `"nixpkgs-21.05pre286914.3cc34f9e559"`
- nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121694
