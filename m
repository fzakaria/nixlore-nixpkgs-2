From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra: toolbox is non-functional
Date: Sat, 22 Aug 2020 21:09:06 +0000
Message-ID: <96035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96035
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
All buttons in the Xpra toolbox fail to produce any result with `ModuleNotFoundError: No module named 'xpra'`

**To Reproduce**
Steps to reproduce the behavior:
1. start xpra with no arguments
2. click the Swiss army knife icon
3. click any button in the Toolbox window
4. observe an error on stderr

**Expected behavior**
the button should perform its advertised function.

**Screenshots**

![the icon](https://user-images.githubusercontent.com/15657735/90965748-2d6f8a00-e4cb-11ea-8bf0-125e9f8f864e.png)
![the toolbox](https://user-images.githubusercontent.com/15657735/90965760-47a96800-e4cb-11ea-931f-ba5e94679259.png)

**Additional context**
In `xpra/client/gtk_base/toolbox.py` we can see that the functionality is implemented by invoking scripts from the `example` subdirectory. The Python path isn't passed down. We could use `$PYTHONPATH` to remedy that, or something else.

**Notify maintainers**
@offlinehacker @numinit

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.60, NixOS, 20.03.2834.666d3103bb7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2834.666d3103bb7"`
 - channels(louis): `"nixos-unstable-20.09pre238896.16fc531784a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96035
