From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sat, 05 Dec 2020 17:09:39 +0000
Message-ID: <105846.r545601778@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#pullrequestreview-545601778
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah bummer, `NIX_PATH=nixpkgs=. nixpkgs-review pr --post-result --checkout commit 105846` shows that 2 packages that depend on this update newly fail (they don't fail on `master`):

```
builder for '/nix/store/srn8ghng75qd8zla37d867g3wxxzx0rc-usbmuxd-2019-11-11.drv' failed with exit code 1; last 10 log lines:
  
  No package 'libplist' found
```
```
builder for '/nix/store/h4gv10gfy2l6s36y5fdd82c7ik2vdbq2-libgpod-0.8.3.drv' failed with exit code 1; last 10 log lines:
  
  No package 'libplist' found
```

Maybe `libplist` changed its `pkg-config` `.pc` file somehow?

---

Edit:

In more detail:

`libgpod` fails with:

```
checking for LIBGPOD... no
configure: error: Package requirements (glib-2.0 >= 2.16.0 gobject-2.0 sqlite3 libplist >= 1.0 gmodule-2.0) were not met:

No package 'libplist' found
```

Odd message `checking for LIBGPOD... no`, given that that's the name of the library itself, but it checks for `libplist`.

On `nixos-unstable` it looks like this:

```
checking for LIBGPOD... yes
```

On `usbmuxd`:

```
checking for libplist >= 1.11... no
configure: error: Package requirements (libplist >= 1.11) were not met:

No package 'libplist' found
```

On `nixos-unstable` it looks like this:

```
checking for libplist >= 1.11... yes
```
