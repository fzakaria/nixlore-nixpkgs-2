From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Fri, 24 Jun 2022 06:08:35 +0000
Message-ID: <178557.c1165232940@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#issuecomment-1165232940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really have to vendor all of these? I'm sure koreader builds fine with any version of most of these dependencies.

That is my next project!

However, **I think that the default `nix-env -iA koreader` should always use the upstream-approved versions of koreader's dependencies.**

If we diverge from the versions used by upstream, any quirks or bugs that arise from our version-bumps will create "support blowback" for upstream... people will complain to them about weird bugs that they can't reproduce without realizing that it's really *our* fault for bumping the version of something (say, `glib` or `openssl`) without testing its effect on `koreader`.

My plan is to add a parameter `unVendor = [ "pname", "pname", "pname" ...` whose default value the largest possible set of dependencies which can be unvendored without breaking the build, and then override that parameter to the empty set (i.e. leave everything vendored) in the `koreader` expression.

So `top-level.nix` would look roughly like:

```nix
  koreader             = callPackage ../applications/misc/koreader/src.nix { unVendor = []; }
  koreader-unvendored  = callPackage ../applications/misc/koreader/src.nix { }
```

We should not mislead people into thinking that `koreader-unvendored` is koreader.  I think it is inevitable that `koreader-unvendored` will become broken quite frequently... I'm not sure I can commit to keeping it unbroken at all times the same way I commit to rapid-response maintainership of `koreader/src.nix` and `vendored.nix`.

> Using a vendored version has the disadvantage of longer build times and untimely security updates.

Yes, and the shorter build times are the main attraction for me, since I'm about to start hacking on koreader... soon my ebook reader will finally have a "totally ignore the touchscreen" mode like all of my dead-tree books do!
