From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Mon, 24 Jul 2023 17:24:37 +0000
Message-ID: <242019.c1648308926@nixpkgs.nixlore.dev>
In-Reply-To: <242019@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#issuecomment-1648308926
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this just the linkcheck plugin? Can we just disable that by making mdbook-linkcheck optional?

Yes, but that requires patching. I tried adding

```nix
  postPatch = ''
    substituteInPlace doc/manual/book.toml \
      --replace "[output.linkcheck]" "[output_disabled.linkcheck]"
  '';
```

and I got

```
GEN    /nix/store/nx3s99mswgzazvl9ccf6fn60rmvdc21g-nix-2.15.1-doc/share/doc/nix/manual/index.html
mv: cannot stat '/nix/store/nx3s99mswgzazvl9ccf6fn60rmvdc21g-nix-2.15.1-doc/share/doc/nix/manual.tmp/html': No such file or directory
make: *** [doc/manual/local.mk:166: /nix/store/nx3s99mswgzazvl9ccf6fn60rmvdc21g-nix-2.15.1-doc/share/doc/nix/manual/index.html] Error 1
```

I'm not sure why that happens. `linkcheck` shouldn't produce any file as far as I can tell so why is `html` missing?
