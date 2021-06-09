From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The vim wrapper doesn't wrap enough
Date: Wed, 09 Jun 2021 17:04:52 +0000
Message-ID: <126386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126386
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I install

```nix
pkgs.vim_configurable.customize {
  name = "vim";
  vimrcConfig = {
    # ...
  };
}
```

I expect to get a package functionally equivalent to `pkgs.vim_configurable` except that it uses the specified config. Instead, it seems like the wrapper only wraps `vim` and its man pages by default, and adds `gvim` if you ask it to, but does not expose the other executables in `/bin` (`view`, `vimdiff`, ...), nor the `.desktop` files and icons (in `/share/desktop` and `/share/icons`).

The wrapper should

- at least: provide a way to include those things
- at most: include everything in the underlying `pkgs.vim_configurable` by default, which is the expected behaviour IMHO.

**Notify maintainers**
@matix2267 @teto @lovek323 @equirosa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126386
