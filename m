From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode missing libGLESv2.so, gpu accel disabled
Date: Fri, 11 Aug 2023 07:45:08 +0000
Message-ID: <248200.c1674336762@nixpkgs.nixlore.dev>
In-Reply-To: <248200@nixpkgs.nixlore.dev>
References: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200#issuecomment-1674336762
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still looking for a `/lib/vscode/libGLESv2.so` after `patchelf --add-needed` either `libGLESv2.so` or `libGLESv2.so.2`.

```
Failed to load GLES library: /nix/store/ljjryfkpg6j7a6dn8awwfh1kcrd31zs4-vscode-1.80.2/lib/vscode/libGLESv2.so: /nix/store/ljjryfkpg6j7a6dn8awwfh1kcrd31zs4-vscode-1.80.2/lib/vscode/libGLESv2.so: cannot open shared object file: No such file or directory
```

`patchelf --print-needed` doesn't contain neither `libGLES` nor `libEGL`.
