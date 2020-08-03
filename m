From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: doesn't display # or ' anymore
Date: Mon, 03 Aug 2020 22:47:11 +0000
Message-ID: <94628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94628
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Symbols like `#` (hash) and `'` (single quote) are rendered with boxes on screen. The following fragment:
```elisp
(list '(a b "#hashtag"))
```
...renders as:
![screenshot of the above with # and ' displayed as boxes](https://user-images.githubusercontent.com/479389/89231574-454f9e80-d5ee-11ea-9185-9edcc07e85bf.png)

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell '<nixos>' -p emacs` (or `<nixpkgs>` - tested both)
2. `emacs --no-init`
3. `C-x b *scratch*`
4. Copy the above example and paste into the buffer

I'm unable to identify which `nixos-rebuild switch` might be the cause since my emacs session is usually as long as the system uptime, during which many `nixos-rebulid`s happen.

**Notify maintainers**
@lovek323 @peti @jwiegley @adisbladis

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.03.2685.977000f149b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2685.977000f149b"`
 - channels(me): `"nixpkgs-20.09pre232692.7db146538e4, nixos-20.03-20.03.2351.f8248ab6d9e"`
 - nixpkgs: `/home/yurb/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: emacs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94628
