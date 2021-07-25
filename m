From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oci-containers: systemd unit early logs lost
Date: Sun, 25 Jul 2021 12:39:44 +0000
Message-ID: <131469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131469
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `virtualisation.oci-containers` to manage containers, early logs (i.e. logs that come from the systemd unit itself rather than from the container) are inherently lost beause of https://github.com/NixOS/nixpkgs/blob/973910f5c31b9ba6c171c33a8bd7199990b14c72/nixos/modules/virtualisation/oci-containers.nix#L265.

This causes problems with debugging issues that prevent the container from starting in the first place.

I suggest leaving `StandardOutput` and `StandardError` unset by default (effectively making them `journal`) and / or expose those parameters in the `oci-containers` module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131469
