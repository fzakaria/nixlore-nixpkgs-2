From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: services.tor.torsocks.server not honored
Date: Thu, 30 Jul 2020 14:34:40 +0000
Message-ID: <94236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94236
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`torsocks` always contacts 127.0.0.1:9050 regardless of the NixOS configuration option.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `torsocks.server` to something else, or use this snippet:
```nix
{
  services.tor = 
    let socksListenAddress = "127.0.0.1:9051";
    in {
    enable = true;
    client = {
      enable = true;
      inherit socksListenAddress;
    };
    torsocks = {
      enable = true;
      server = socksListenAddress;
    };
  };
}
```
2. Run `torsocks curl ifconfig.me`
3. Observe

**Expected behavior**
torsocks should be able to contact the Tor daemon no matter the choice of address.

**Screenshots**

**Additional context**
When using strace, we can see that torsocks looks inside its derivation for the torsocks.conf file. It's a stock file. The file containing the correct settings is in /etc.
```
openat(AT_FDCWD, "/nix/store/018077dw3d3jq65vcgz3cnybk408jblv-torsocks-2.3.0/etc/tor/torsocks.conf", O_RDONLY) = 3
```
`torsocks-faster` doesn't have this problem. I think the simplest fix would be to apply `wrapTorsocks` to slow torsocks too.

**Notify maintainers**

@Phreedom @thoughtpolice

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.53, NixOS, 20.03.2670.b33ff917c60 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2670.b33ff917c60"`
 - channels(louis): `"nixpkgs-20.03.2668.7c85b915892, nixpkgs-unstable-20.09pre236343.78215a8395f"`
 - nixpkgs: `/home/louis/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94236
