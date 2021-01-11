From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New reproducibility NIX_CFLAGS_COMPILE breaks ccache caching
Date: Mon, 11 Jan 2021 17:13:36 +0000
Message-ID: <109033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109033
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After https://github.com/NixOS/nixpkgs/pull/102251, a new `-frandom-seed` C compiler flag is inserted with a value that changes whenever the derivation hash has changed. This will change the ccache cmdline hash, completely defeating any use of `ccacheWrapper` etc.

**Additional context**
*Arguably*, ccache should probably ignore `frandom-seed` since caching modulo that value is no worse than caching a cmdline that did not contain the flag in the first place, which effectively sets it to a random value. But it would be great to be able to at least opt out of the new behavior until this is "fixed" upstream (if accepted at all).

**Notify maintainers**
@andir 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: programs.ccache
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109033
