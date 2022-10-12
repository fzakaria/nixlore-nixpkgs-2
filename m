From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btrbk: settings option (in NixOS module) mishandles non-volume sections
Date: Wed, 12 Oct 2022 12:26:18 +0000
Message-ID: <195660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195660
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[`servcies.btrbk.instances.<name>.settings`](https://nixos.org/manual/nixos/unstable/options.html#opt-services.btrbk.instances._name_.settings) is a nested attribute set, implying that the configuration should be order independent and hierarchical (like JSON).  On the contrary, btrbk's configuration file is order sensitive (options always apply to the previous global/`volume`/`subvolume` section) and ignore hierarchy (indentation in config is for human readability only); see [this note](https://github.com/digint/btrbk/blob/master/btrbk.conf.example#L111) in btrbk's example configuration.  This information can be found in `man btrbk.conf` too.

### Expected behavior
The structure of `settings` in the NixOS module should conform to the way that the configuration actually works.  In this case, the configuration is an ordered list of pairs, but since Nix does not really have this data type, probably a text block like `extraConfig`s elsewhere would be most appropriate.  The current `settings` attribute should be deprecated.

I can make a PR for this if the above changes look appropriate.

### Notify maintainers
@oxalica

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195660
