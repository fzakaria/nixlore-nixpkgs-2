From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cypress: EACCESS when running project in browser
Date: Mon, 10 May 2021 08:13:07 +0000
Message-ID: <122425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122425
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Have a project with `pkgs.cypress` in its nix-shell
2. Run the `Cypress` executable in the nix-shell
3. Observe error message:

-----

**Title:** Error launching browser

**Message:** EACCES: permission denied, open '/home/user/.config/Cypress/cy/production/browsers/chromium-stable/interactive/CypressExtension/background.js'

**Stack trace:**
```
Error: EACCES: permission denied, open '/home/user/.config/Cypress/cy/production/browsers/chromium-stable/interactive/CypressExtension/background.js'


```

-----


**Expected behavior**

Cypress runs the project without error.

**Screenshots**


**Additional context**

It appears that cypress is copying read-only files from the Nix store.

Normally, it would copy from `node_modules`, which is expected to be ~messy~ writable.

This problem occurs regardless of whether `node_modules` is normal or a symlink to yarn2nix output.

**Notify maintainers**

@thorstenweber83
@mmahut

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cypress
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122425
