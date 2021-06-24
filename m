From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: init at 0.3.2
Date: Thu, 24 Jun 2021 16:25:32 +0000
Message-ID: <127971.rc658103242@nixpkgs.nixlore.dev>
In-Reply-To: <127971.rc657828913@nixpkgs.nixlore.dev>
References: <127971@nixpkgs.nixlore.dev> <127971.rc657828913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127971#discussion_r658103242
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    # Tests in general hardcode `git` location.
> +    sed -i -e "s|/usr/bin/git|${git}/bin/git|" ./src/testing.rs
> +  '';
> +
> +  preCheck = ''
> +    # Tests require path to git.
> +    export PATH_TO_GIT=${git}/bin/git

I have tested it, it actually works, building `pkgsCross.raspberryPi.git-branchless`:

```
/nix/store/fqhzq1qviiqwpixwxnw1xihvaw2brnnl-git-branchless-armv6l-unknown-linux-gnueabihf-0.3.2
```

The `bin/git-branchless` contains no references to `bin/echo` or `bin/git`; the former is only used in a `#[test]` section, and the other one `src/testing.rs` might be in testing as well.

It seems that cargo builds already skip running tests when cross compiling:

```
Finished cargoBuildHook
installing
Executing cargoInstallHook
Finished cargoInstallHook
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fqhzq1qviiqwpixwxnw1xihvaw2brnnl-git-branchless-armv6l-unknown-linux-gnueabihf-0.3.2
shrinking /nix/store/fqhzq1qviiqwpixwxnw1xihvaw2brnnl-git-branchless-armv6l-unknown-linux-gnueabihf-0.3.2/bin/git-branchless
armv6l-unknown-linux-gnueabihf-strip is /nix/store/a4yimbbcm3q1f0ilg5ixig4qhcakbnzm-armv6l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv6l-unknown-linux-gnueabihf-strip
stripping (with command armv6l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/fqhzq1qviiqwpixwxnw1xihvaw2brnnl-git-branchless-armv6l-unknown-linux-gnueabihf-0.3.2/bin 
patching script interpreter paths in /nix/store/fqhzq1qviiqwpixwxnw1xihvaw2brnnl-git-branchless-armv6l-unknown-linux-gnueabihf-0.3.2
checking for references to /build/ in /nix/store/fqhzq1qviiqwpixwxnw1xihvaw2brnnl-git-branchless-armv6l-unknown-linux-gnueabihf-0.3.2...
copying 1 paths...
```

Not sure which code does that skipping though.

---

So all seems to work with the current approach.
