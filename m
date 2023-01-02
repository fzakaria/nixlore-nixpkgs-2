From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nitter is unable to fetch a token if service starts before network is fully up
Date: Mon, 02 Jan 2023 19:53:43 +0000
Message-ID: <208797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208797
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This issue was described by kvtb at https://discourse.nixos.org/t/how-to-append-string-to-existing-value-from-a-module/24335/6

Quoting:
> This is specific to the Nitter module. If the systemd service starts before the network is fully up, Nitter will not be able to fetch a token and you will always get this message:
> Instance has been rate limited.
> Use another instance or try again later.

### Proposed solution (courtesy of kvtb)

Extende the ExecStartPre with something like:

```nix
systemd.services.nitter.serviceConfig.ExecStartPre = ''
   ${pkgs.busybox}/bin/sh -c '(while ! ${pkgs.busybox}/bin/nc -z -v -w1 twitter.com 443 2>/dev/null; do
        echo "Waiting for Twitter to be reachable...";
        sleep 2;
      done); sleep 2'
''
```

### Additional notes

Currently the unit depends on `After=network.target`, maybe there is something smarter to do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208797
