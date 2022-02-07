From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd cannot update its config
Date: Mon, 07 Feb 2022 19:05:35 +0000
Message-ID: <158497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158497
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`fwupd` has features that can be activated from its CLI, e.g., automatic upload of reports. Because Nix makes the config drop-in read-only symlinks, the config cannot be persisted.

### Steps To Reproduce

```
sudo fwupdmgr get-updates
```
Say yes to uploading reports, and yes to doing so automatically in the future.

### Expected behavior

An application should be able to update its config.

### Additional context

This is a design question to a degree. Nix could run a daemon that watches a defined set of files for changes and tracks them, or define a replacement store etc.. I am not sure how it's done for other services such as NetworkManager.

### Notify maintainers

@jtojnar @maxeaubrey 

### Metadata

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158497
