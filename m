From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sat, 22 May 2021 21:28:31 +0000
Message-ID: <124057.rc637452652@nixpkgs.nixlore.dev>
In-Reply-To: <124057.patch.6a3d82e43367@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev> <124057.patch.6a3d82e43367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637452652
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontWrapGApps = true; # non-standard location, need to wrap the executables manually
> +
> +    postFixup = ''
> +      sed -i 's#/usr/bin/pkexec#pkexec\x00\x00\x00\x00\x00\x00\x00\x00\x00#g' "$out/${primaryBinary}"

This no longer works; `strace` shows that it `stat()`s the file first, which fails:

```c
stat("/usr/bin/pkexec", 0x7f3959ff98b0) = -1 ENOENT (No such file or directory)
```

We may need to look again into `libredirect`, undoing https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612799394, because NixOS's path to `pkexec` is longer than this one.
