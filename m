From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add documentation for `writePython3` and friends
Date: Sun, 07 Jun 2020 18:37:51 +0000
Message-ID: <89759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89759
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have the ability to write shell script within Nixpkgs with `writeScript`, but as soon as we want to write small scripts based on python libraries we have no simple solution. We can fallback on using `nix-shell` but this is not a nice approach when generating code such as within NixOS, as `nix-shell` would be interpreted during the execution and might change behaviour of the channel get update, or might simply not work if the user has no access to the nix daemon.

This is suggestion to add `writePythonScript` as short-cut for generating simple python scripts, which might be used as systemd tasks/services in NixOS.

Here is a small draft of what this might look like:
https://gist.github.com/nbp/ae53756de2c84a94582b92b89aa1e9ce#file-writepythonscript-nix

(cc @domenkozar )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89759
