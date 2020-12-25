From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt Creator profiling tools missing `perfparser`
Date: Fri, 25 Dec 2020 16:49:16 +0000
Message-ID: <107585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107585
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Qt Creator profiling tools are not working because of a missing prerequisite: `perfparser`.

**To Reproduce**
Steps to reproduce the behavior:
1. Start Qt Creator with a simple C/C++ project
2. In the Analyze menu choose the Performance Analyzer command
3. You get the following error:
```
Could not start the perfparser utility program.
Make sure a working Perf parser is available at the location given
by the PERFPROFILER_PARSER_FILEPATH environment variable.
```

`perfparser` is indeed missing.

**Expected behavior**
The program gets profiled.

**Notify maintainers**
@deadloko @dtzWill @abbradar 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2344.a3a3dda3bac (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(minibill): `"home-manager-20.09, unstable-21.03pre259605.57a787c9fa9"`
 - channels([- omitted, also, irrelevant -]): `"home-manager-20.03, unstable-21.03pre243434.e0759a49733"`
 - channels(root): `"nixos-20.09.2344.a3a3dda3bac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107585
