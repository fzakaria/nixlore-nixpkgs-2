From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 16:01:27 +0000
Message-ID: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to NixOS 22.05 I'm seeing packagekit crashing like this:

```
Jun 18 06:30:53 whitetip systemd[1]: Started PackageKit Daemon.
Jun 18 06:30:53 whitetip PackageKit[2234311]: uid 1000 is trying to obtain org.freedesktop.packagekit.system-sources-refresh auth (only_trusted:0)
Jun 18 06:30:53 whitetip PackageKit[2234311]: uid 1000 obtained auth for org.freedesktop.packagekit.system-sources-refresh
Jun 18 06:31:34 whitetip PackageKit[2234311]: refresh-cache transaction /3749_bcabdaad from uid 1000 finished with success after 40613ms
Jun 18 06:31:34 whitetip packagekitd[2234311]: terminate called after throwing an instance of 'std::bad_variant_access'
Jun 18 06:31:34 whitetip packagekitd[2234311]:   what():  std::get: wrong index for variant
Jun 18 06:31:49 whitetip systemd[1]: packagekit.service: Main process exited, code=killed, status=6/ABRT
Jun 18 06:31:49 whitetip systemd[1]: packagekit.service: Failed with result 'signal'.
```

This didn't happen on NixOS 21.11.

UPDATE / TL;DR: Having any package installed with `nix-env` breaks the nix backend of packagekit in nixos>=22.05.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178163
