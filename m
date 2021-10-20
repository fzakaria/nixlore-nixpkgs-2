From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't execute any fish command after 21.05 rebuild.
Date: Wed, 20 Oct 2021 20:59:33 +0000
Message-ID: <142418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After running `sudo nixos-rebuild switch`, I can't execute any fish command as user:
```
One of your arguments exceeds the operating system's argument length limit.
```
After manually rebooting (I can't even reboot from terminal) the window manager starts with the browser and all my terminals  already showing those errors. The only I can do is to login as root from a text tty and from there (with bash, didn't tried with fish) rebuild the system after commenting the line `users.users.me.shell = pkgs.fish;` in configuration.nix. Then afer rebooting again I can login as user and execute commands from bash, it's even possible to start fish from bash and execute fish commands. If I try enabling `users.users.me.shell = pkgs.fish;` and recompiling again, its starts to fail as before.

### Notify maintainers
@cole-h

### Metadata
Can't run `nix-shell -p nix-info --run "nix-info -m"`, nixpkgs not in path. Nixos version is 21.05

Maintainer information:
```yaml
attribute: users.users.<name>.shell
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142418
