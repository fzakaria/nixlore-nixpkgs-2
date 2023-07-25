From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchYarnDeps doesn't follow redirect
Date: Tue, 25 Jul 2023 17:28:39 +0000
Message-ID: <245415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245415
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fetchYarnDeps doesn't follow redirect. http module in nodejs doesn't follow redirect. E.g., fetchYarnDeps doesn't work with registry.npmmirror.com. Example url: https://registry.npmmirror.com/@ant-design/react-slick/-/react-slick-0.28.4.tgz.

I thought we should just use curl. It would be much easier than writting a home-made http client in js.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Fetch a yarn.lock with npmmirror.
2. Hash mismatch because fetchYarnDeps only get a 302 response and it calculates hash for it.
3. ...

### Expected behavior
The fetchYarnDeps should works as a normal http client, e.g. curl. It should be clever enough to follow redirect.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
@NixOS/node

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245415
