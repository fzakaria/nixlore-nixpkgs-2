From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slightly confusing user management in the NixOS installation guide
Date: Tue, 08 Sep 2020 05:26:17 +0000
Message-ID: <97422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Installing section](https://nixos.org/manual/nixos/stable/index.html#sec-installation-installing) of the NixOS manual:

- It asks us to add user using `useradd`, while the generated config suggests creating the user declaratively.
- If user was created declaratively but without a password (as the generated config suggests), and login manager was enabled, the user account will be preselected, even though it will not be possible to log in.
- It asks us to change root password, even though we just set it through `nixos-install` in the previous step.
- It asks us to login as root but SDDM (suggested in the config) does not allow root login.
- It shows `$` prompts in the last step, even thought it probably means `#`.
- But really, we probably should not permit root login by default, like other distros.

Mentioned by https://distrowatch.com/weekly.php?issue=20200907#nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97422
