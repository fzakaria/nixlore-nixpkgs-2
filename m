From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.hap-python: incorrect hash and cached source, package ends up building wrong version
Date: Sat, 08 Jul 2023 09:57:48 +0000
Message-ID: <242236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242236
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package `python311Packages.hap-python` was updated from 4.6.0 to 4.7.0 in #238611, but as can be seen from the diff, the hash didn't change. I suspect the upstream repo published an incorrect tag, the PR was merged, and then the upstream repo deleted and retagged, as the upstream tag now points at the correct source. However, the incorrect source seems to have been cached, meaning `nix build nixpkgs#python311Packages.hap-python.src` gives me the source to 4.6.0, and `nix build nixpkgs#python311Packages.hap-python.src --rebuild` fails with a hash mismatch.

This issue breaks home assistant's HomeKit support.

### Notify maintainers

@fabaff @Oro

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242236
