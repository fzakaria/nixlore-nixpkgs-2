From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librewolf can't be updated with update script
Date: Wed, 30 Aug 2023 06:27:28 +0000
Message-ID: <252276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252276
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Librewolf can't be updated to latest version with the existing update script.

Git submodules were removed. They were replaced with [`wget` commands](https://gitlab.com/librewolf-community/browser/source/-/blob/32e0ca7bf6a23995965d758d160aa603c2b20980/scripts/librewolf-patches.py#L116). There are a few reproducibility deficiencies. First, the files are fetched from a moving target (master branch). Second, there is no hash pinning or checking.

Doing this in a Nix build without upstream changes would involve making a guess about the settings repository version. We could look at the time of commit (or tag, or release?) in the Librewolf repository, then find the closest matching commit in the settings repository. Then, we could record the rev and sha256 hash in a JSON lock file in nixpkgs.

I probably won't be available to work on this for a few weeks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252276
