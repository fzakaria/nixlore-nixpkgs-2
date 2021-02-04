From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimacs: don't assume vimPackage has a version attribute
Date: Thu, 04 Feb 2021 22:46:24 +0000
Message-ID: <111961.c773653195@nixpkgs.nixlore.dev>
In-Reply-To: <111961@nixpkgs.nixlore.dev>
References: <111961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111961#issuecomment-773653195
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually no, this should not affect Hydra's build at all. It only matters in the case where the `macvim` package has been modified in an overlay, such as by specifying

```nix
self: super:

{
  macvim = super.macvim.configure {
    packages.nixPlugins = with self.vimPlugins; {
      start = [ vim-fugitive ];
      opt = [];
    };
  };
}
```

The results of `macvim.configure` is a `buildEnv`, which only specifies name rather than pname/version. But the default `macvim` package has pname/version already, so the `lib.getVersion vimPackage` will produce the same value as `vimPackage.version`.
