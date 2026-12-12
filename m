From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.docker: keep the container running until docker stop
Date: Sat, 12 Dec 2026 21:30:23 +0000
Message-ID: <601542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601542
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/bin/sleep 10` → `--init` + `/bin/sleep infinity`

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] NixOS tests in `nixos/tests`
```console
$ nix build .#nixosTests.docker --no-link -L --rebuild
vm-test-run-docker> [18.52s] docker: (finished: must succeed: docker stop sleeping, in 0.21 seconds)
vm-test-run-docker> [19.58s] test script finished in 19.57s
```
Reproducer · local VM · d2b7e2af8f91
```diff
+    docker.sleep(11)
     docker.succeed("docker ps | grep sleeping")
```
| `docker run` | `docker ps \| grep sleeping` | `docker stop sleeping` |
| --- | --- | --- |
| `/bin/sleep 10` | exit 1 | N/A |
| `--init` + `/bin/sleep infinity` | exit 0 | 0.26 s |

Assisted-by: OpenAI Codex (GPT-6.3-Astra) · patch, VM tests, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601542
base-commit: 1070813e9c51d0d156d6eb28845db224bfd1b1bc
