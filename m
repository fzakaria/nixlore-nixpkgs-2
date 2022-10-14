From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exploitdb : missing dependencies
Date: Fri, 14 Oct 2022 10:36:14 +0000
Message-ID: <195956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195956
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Looks like [exploitdb package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/security/exploitdb/default.nix#L32) is missing dependencies (sed, tput, and hawk).

```
bash-5.1# searchsploit afd windows local
[i] Found (#1): /nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 1002: sed: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 533: tput: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 612: sed: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 612: awk: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 612: awk: command not found
Exploits: No Results
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 533: tput: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 612: sed: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 612: awk: command not found
/nix/store/vhdv7n97ilcyi0jg4lr86glaprw3jrq1-exploitdb-2022-05-18/share/exploitdb/searchsploit: line 612: awk: command not found
Shellcodes: No Results
```

### Steps To Reproduce

1. Run `nixos/nix:2.11.1` docker image
2. Install `searchsploit` using `nix-env -iA nixpkgs.exploitdb`
3. Try to search any exploit (above, first command example from searchsploit help)

### Additional context
To make sure that was the only problem, I built an `ubuntu:22.04` (which has sed, tpu and hawk by default) docker image with Nix installed (see [Dockerfile](https://gist.github.com/senges/96aa696cc1687220abefd533cc4bf903)). Everything worked as expected.

### Notify maintainers
Hello @applePrincess @fabaff, thanks for taking part of the effort of bringing pentesting tools to Nix ! :wave:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195956
