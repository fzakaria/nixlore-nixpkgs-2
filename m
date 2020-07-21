From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/shadow should belong to the shadow group
Date: Tue, 21 Jul 2020 08:00:27 +0000
Message-ID: <93580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93580
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently, /etc/shadow belongs to the root group. For many use cases, this poses no problems, but when some program needs to use PAM to authenticate on the behalf of multiple users, the program needs to be executed as root (which seems generally unacceptable security-wise). One example is PAM authentication in Nginx, where the [NixOS wiki currently recommends running Nginx as root](https://nixos.wiki/wiki/Nginx#Authentication_via_PAM) (see discussion [here](https://discourse.nixos.org/t/nginx-pam-access-to-etc-shadow/6218) on this).

**Expected behavior**

I think it's reasonable for /etc/shadow to belong to a group called "shadow" so users can make the decision on letting some programs/users read /etc/shadow. [Debian seems to do this as well](https://wiki.debian.org/SystemGroups#Groups_without_an_associated_user).

If maintainers agree this is a reasonable thing to do, and if someone can confirm if this change is as simple as adding a group called shadow and adding a line in update-users-group.pl chown-ing /etc/shadow to root:shadow, then I'll create a PR.

**Notify maintainers**

@edolstra @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93580
