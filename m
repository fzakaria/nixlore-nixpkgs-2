From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppImages can't get past `tauri-utils`' check
Date: Wed, 05 Apr 2023 20:08:43 +0000
Message-ID: <200955.c1498065168@nixpkgs.nixlore.dev>
In-Reply-To: <200955@nixpkgs.nixlore.dev>
References: <200955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200955#issuecomment-1498065168
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the code, `tauri-utils` is checking that the executable path starts with `/tmp/.mount_`.
The executable path is got via `current_exe()`, [which is implemented by reading `/proc/self/exe`](https://doc.rust-lang.org/src/std/sys/unix/os.rs.html#357).
Any good way to fake it on [appimage-exec.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/appimage-exec.sh)?
