From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeInitrdNG: Strip more and remove output
Date: Sun, 01 May 2022 13:08:16 +0000
Message-ID: <171134.rc862473266@nixpkgs.nixlore.dev>
In-Reply-To: <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
References: <171134@nixpkgs.nixlore.dev> <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171134#discussion_r862473266
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -85,12 +83,25 @@ fn copy_file<P: AsRef<Path> + AsRef<OsStr>, S: AsRef<Path>>(
> [...]
> 
> +    // Make file writable to strip it
> +    let mut permissions = fs::metadata(&target)?.permissions();
> +    permissions.set_readonly(false);
> +    fs::set_permissions(&target, permissions)?;
> +
> +    // Strip further than normal
> +    if !Command::new("strip").arg("--strip-all").arg(OsStr::new(&target)).output()?.status.success() {

What happens when `strip` isn't on `PATH`? This matters for the `shutdownRamfs` stuff, which currently uses `systemd.services.generate-shutdown-ramfs.path` to provide `ldd` and `patchelf`. Maybe we should make it a wrapper?
