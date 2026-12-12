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
Message-ID: <20261212213023.6EyvdV51KtVcQZwzkEeVy4PYXZD8KmwUlWN5WqrN_js@z>

In `nixos/tests/docker.nix`, the test container runs `/bin/sleep 10`. Under load, the container can exit before `docker ps | grep sleeping` runs, failing the test.

Change the container command to `/bin/sleep infinity` so it stays up until `docker stop sleeping`, and pass `--init` so PID 1 handles `SIGTERM` and stops in ~0.2s instead of waiting 10s for `SIGKILL`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
```console
$ nix build .#nixosTests.docker --no-link -L --rebuild
vm-test-run-docker> [18.52s] docker: (finished: must succeed: docker stop sleeping, in 0.21 seconds)
vm-test-run-docker> [19.58s] test script finished in 19.57s
```
Reproducer with 11s delay before docker ps (d2b7e2af8f91)
```diff
+    docker.sleep(11)
     docker.succeed("docker ps | grep sleeping")
```
| `docker run` | `docker ps \| grep sleeping` | `docker stop sleeping` |
| --- | --- | --- |
| `/bin/sleep 10` | exit 1 | N/A |
| `--init` + `/bin/sleep infinity` | exit 0 | 0.26s |

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests

Assisted-by: OpenAI Codex (GPT-6.3-Astra) · patch, VM tests, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601542
base-commit: 1070813e9c51d0d156d6eb28845db224bfd1b1bc
