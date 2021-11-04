From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potential regression / unexplained change in `buildEnv` string handling
Date: Thu, 04 Nov 2021 16:39:06 +0000
Message-ID: <144628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144628
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhere between 20.03 and 21.11 one of the rather user-unfriendly errors
```
error: path '/nix/store/...' does not exist and cannot be created
````

appeared in my usage (see also https://github.com/NixOS/nix/issues/4462).

I have a `systemd.services.<name>.path` usage like this:
```nix
path = [
  "${
    pkgs.buildEnv {
      name = "benaco-server-environment";
      paths = pkgs.mypackage.myPassthruField; # list of packages
      pathsToLink = [
        "/bin"
      ];
    }
  }"
];
```
On current `nixos-unstable` (towards 21.11) it newly produces:
```
error: path '/nix/store/2d4mhcg4p0gahxakk1dg6b86g1cb1a45-myservice-environment' does not exist and cannot be created
```
The workaround: Remove the string interpolation `"${...}"`, replacing it by `(...)`:
```nix
path = [
  (
    pkgs.buildEnv {
      name = "benaco-server-environment";
      paths = pkgs.mypackage.myPassthruField; # list of packages
      pathsToLink = [
        "/bin"
      ];
    }
  )
];
```
This works because [`systemd.services.<name>.path`](https://search.nixos.org/options?channel=21.05&show=systemd.services.%3Cname%3E.path&from=0&size=50&sort=relevance&type=packages&query=systemd.services.%3Cname%3E.path) accepts

> **Type** `list of package or strings`

So `list of package` works, but `list of strings` is somehow broken now.

Anybody know why that could be?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144628
