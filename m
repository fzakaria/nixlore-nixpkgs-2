From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Mon, 19 Jun 2023 13:59:08 +0000
Message-ID: <169475.c1597243285@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-1597243285
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for asking here, but how is this supposed to work? Because I still end up with two versions of the same package, when I do something like: 

```nix
  pythonOverlay = final: prev: {
    weakPython = final.python311.override {
      openssl = true;
      openssl_legacy = final.weakOpenssl;
      packageOverrides = pyfinal: pyprev: {
        pyopenssl = pyprev.pyopenssl.override { openssl = final.weakOpenssl; };
        cryptography = pyprev.cryptography.override { openssl = final.weakOpenssl; };
      };
      self = final.weakPython;
    }
 ```
 
e.g. building `weakPython.pkgs.beautifulsoup4`

```
Found duplicated packages in closure for dependency 'packaging': 
  packaging 23.0 (/nix/store/2y2542j56m4zk5c5bz4wiyp9wdanfnj1-python3.11-packaging-23.0/lib/python3.11/site-packages)
  packaging 23.0 (/nix/store/47jcryfc1gn7d52nvrwzdxg5bvqr1zgs-python3.11-packaging-23.0/lib/python3.11/site-packages)
Found duplicated packages in closure for dependency 'six': 
  six 1.16.0 (/nix/store/41cwsgbqz23lr8pz73y91nabclgd31gb-python3.11-six-1.16.0/lib/python3.11/site-packages)
  six 1.16.0 (/nix/store/skpaa2kjggn9ycxi842rpj4izydvbfb8-python3.11-six-1.16.0/lib/python3.11/site-packages)
```
