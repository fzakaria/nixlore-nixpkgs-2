From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netatalk pulls in X11, even with environment.noXlibs
Date: Sun, 18 Oct 2020 16:03:16 +0000
Message-ID: <100997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100997
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`netatalk` depends on X11, even when `noXlibs` is `true`. This is a little surprising as it has nothing to do with X.

**To Reproduce**

- Observe that `libX11` appears in the deps of `netatalk`
    
    ```
    nix-store --query --requisites $(nix-instantiate -A netatalk) | grep X11
    ```

or

- Observe that it depends on `X11`
- Build a system using `netatalk` on a very slow armv7l server
- Observe that lots of time has passed :)

**Screenshots**

![image](https://user-images.githubusercontent.com/857308/96373211-9575e000-119d-11eb-8a00-082229b60457.png)
 
**Notify maintainers**

The most suspicious link in the chain (to me) is the dependency of pygobject on cairo, so: @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100997
