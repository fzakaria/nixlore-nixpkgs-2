From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clamav service doesn't create its state dir
Date: Tue, 23 Aug 2022 08:52:43 +0000
Message-ID: <187992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Steps To Reproduce
Set `services.clamav.daemon.enable = true;` and get
  ```
  clamd[1221]: LibClamAV Error: cl_load(): No such file or directory: /var/lib/clamav
  systemd[1]: clamav-daemon.service: Main process exited, code=exited, status=1/FAILURE
  ```

I did this on fresh NixOS 22.05, but I can't see any related recent change on master either.

#### Notify maintainers
@robberer @qknight @globin

#### Workaround
For now I did:
```nix
{
  systemd.services.clamav-daemon.serviceConfig = {
    StateDirectory = "clamav";
  };
}
```
but you may prefer a different way of doing this in the service, e.g. tmpfiles.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187992
