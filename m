From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: symlink libcef instead of copy
Date: Wed, 11 Oct 2023 16:36:48 +0000
Message-ID: <259216.c1758080295@nixpkgs.nixlore.dev>
In-Reply-To: <259216@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216#issuecomment-1758080295
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still need to remove symlinks before patchelf hook , it seems to me patchelf hook tries to patch all .so files, which will fail since it's symlink to read only nix store. Error if I won't rm symlinks before patchelf
> 
> ```
> stripping (with command strip and flags -S -p) in  /nix/store/qfidkfs3k6kvpz0jf1qx1f8lhlkh4q6n-obs-studio-amf-29.1.3/lib /nix/store/qfidkfs3k6kvpz0jf1qx1f8lhlkh4q6n-obs-studio-amf-29.1.3/bin
> patchelf: open: Permission denied
> ```

That's unfortunate! I hadn't anticipated this would be a problem. In that case, I don't think we have a choice but to do that dance, unless `autoPatchelfHook` were to be modified to skip symlinks. Either way, I don't think that needs to hold this up from getting merged.
