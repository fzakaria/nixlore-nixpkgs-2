From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 1.2.1 -> 2.0.1
Date: Mon, 22 Jan 2024 21:41:57 +0000
Message-ID: <238245.c1904869993@nixpkgs.nixlore.dev>
In-Reply-To: <238245@nixpkgs.nixlore.dev>
References: <238245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238245#issuecomment-1904869993
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue you mentioned @MGlolenstine:

```
❯ /nix/store/q8i5r0a5pxyxgkw35cr351zx39a8y37c-fermyon-spin-1.3.0/bin/spin deploy
The `cloud` plugin is required. Installing now.
Plugin 'cloud' was installed successfully!

Description:
	Commands for publishing applications to the Fermyon Cloud.

Homepage:
	https://github.com/fermyon/cloud-plugin
Error: No such file or directory (os error 2)
```

Patching the interpreter did work for me: after spin downloads the binary I ran:

```
$ patchelf --set-interpreter /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib64/ld-linux-x86-64.so.2 ~/.local/share/spin/plugins/cloud/cloud
```

We can probably do a bit better, I'd have to double check with spin.

Also, I have submitted https://github.com/NixOS/nixpkgs/pull/283008 that supersedes this PR.
