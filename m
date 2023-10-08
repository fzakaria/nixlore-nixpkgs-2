From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: symlink libcef instead of copy
Date: Sun, 08 Oct 2023 16:01:26 +0000
Message-ID: <259216.c1752093368@nixpkgs.nixlore.dev>
In-Reply-To: <259216@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216#issuecomment-1752093368
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deviant In my NUR I've made [patch](https://github.com/materusPL/Nixerus/blob/testing/pkgs/apps/obs/link-cef-instead-install.patch) to symlink cef instead of install in cmake.  Also changed [libcef](https://github.com/materusPL/Nixerus/blob/testing/pkgs/libs/libcef.nix) to have non changed hierarchy in `$out/share/cef`. That's my [obs](https://github.com/materusPL/Nixerus/blob/testing/pkgs/apps/obs/default.nix).

I still need to remove symlinks before patchelf hook , it seems to me patchelf hook tries to patch all .so  files, which will fail since it's symlink to read only nix store. Error if I won't rm symlinks before patchelf
```
stripping (with command strip and flags -S -p) in  /nix/store/qfidkfs3k6kvpz0jf1qx1f8lhlkh4q6n-obs-studio-amf-29.1.3/lib /nix/store/qfidkfs3k6kvpz0jf1qx1f8lhlkh4q6n-obs-studio-amf-29.1.3/bin
patchelf: open: Permission denied
```

Or did I misunderstood something about cmake?
