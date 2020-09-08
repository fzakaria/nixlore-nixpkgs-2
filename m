From: "agm65" <agm65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transgui error message with Transmission 3.0 server - Duplicate object member: "status"
Date: Tue, 08 Sep 2020 07:40:05 +0000
Message-ID: <97430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97430
X-GitHub-Login: agm65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
transgui 5.18.0 error message - Duplicate object member: "status".
![Screenshot from 2020-09-08 17-02-24](https://user-images.githubusercontent.com/31682425/92446950-f3f08b80-f1f9-11ea-9f55-cba76fa41f33.png)

**To Reproduce**
Opening application and connecting to Transmission server remote RPC running version 3.00. i.e. Both client and server are current nixos-unstable.

**Expected behavior**
Connect to server normally

**Additional context**

Able to fix it with patch mentioned here https://gitmemory.com/issue/transmission-remote-gui/transgui/1325/670599265
```
  # Package Overrides
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in
  rec {
    transgui = super.transgui.overrideAttrs (oldAttrs: rec {
      patches =
      [ (pkgs.fetchpatch {
          url = "https://patch-diff.githubusercontent.com/raw/transmission-remote-gui/transgui/pull/1329.patch";
          sha256 = "09709v8lyh6m5cagckyqw7ial0z6jxnwqz9x5l32ff1zcd3y441h";
        })
      ];
    });
  };
```

**Notify maintainers**
@ramkromberg

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.6, NixOS, 20.09pre242714.a31736120c5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre242714.a31736120c5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: transgui
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97430
