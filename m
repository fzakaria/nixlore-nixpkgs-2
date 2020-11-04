From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OCI containers output in systemd journal
Date: Wed, 04 Nov 2020 14:57:13 +0000
Message-ID: <102768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102768
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The log output for OCI containers is no longer linked to the systemd service in the systemd journal. So it is no longer possible to use `journalctl -u <service_name>` to filter out the log output of a specific container.

This change is due to the introduction of lines 233 and 234 [here][source].

[source]: https://github.com/NixOS/nixpkgs/blob/42dfa16df49a6a247385858e933dcebee18cdb81/nixos/modules/virtualisation/oci-containers.nix#L233

**To Reproduce**
Steps to reproduce the behavior:
1. Define a container outputting logs to stdout and start it
2. Run `journalctl -u <service_name>`
3. The logs are not being shown as they were before

**Expected behavior**
In 20.03 the logs could easily be filtered by using the above-mentioned command.

**Notify maintainers**
@adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102768
