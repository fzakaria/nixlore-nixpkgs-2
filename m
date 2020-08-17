From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin: Some website tabs crash reproducibly
Date: Mon, 17 Aug 2020 09:08:33 +0000
Message-ID: <95665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95665
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to open some web pages in tor-browser-bundle-bin, the tab reproducibly crashes after load.
This issue does not appear in the Windows build or when running the Linux64 build under Ubuntu, so this bug appears to be related to the Nix packaging.
It also isn't related to a broken browser profile, as deleting `~/.local/share/tor-browser` does *not* resolve the issue.

Link to upstream bug: https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/33186

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p tor-browser-bundle-bin --run tor-browser`
2. Try opening one of the websites https://facebookcorewwwi.onion/ http://planet.blogsport.de/
3. See the tab crash after loading has finished

**Screenshots**
![Screenshot_20200817_104618](https://user-images.githubusercontent.com/1479555/90376531-e6226d00-e076-11ea-985a-9fd20be9b8df.png)

**Additional context**
tor-browser-bundle-bin-9.5.3 from nixpkgs 20.03.2790.b4dac6714d7

**Notify maintainers**

@offlinehacker @matejc @doublec @thoughtpolice @joachifm @hax404 @scaredmushroom ( @andir for firefox knowledge)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tor-browser-bundle-bin
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95665
