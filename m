From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeInitrdNG: Strip more and remove output
Date: Sun, 01 May 2022 13:15:16 +0000
Message-ID: <171134.rc862474025@nixpkgs.nixlore.dev>
In-Reply-To: <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
References: <171134@nixpkgs.nixlore.dev> <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171134#discussion_r862474025
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -51,16 +50,15 @@ fn patch_elf<S: AsRef<OsStr>, P: AsRef<OsStr>>(mode: S, path: P) -> Result<Strin
> [...]
>      queue: &mut NonRepeatingQueue<Box<Path>>,
>  ) -> Result<(), Error> {
> -    fs::copy(&source, target)?;
> +    fs::copy(&source, &target)?;
> 
>      if !Command::new("ldd").arg(&source).output()?.status.success() {
> -        //stdout(Stdio::inherit()).stderr(Stdio::inherit()).
> -        println!("{:?} is not dynamically linked. Not recursing.", OsStr::new(&source));

While we're at it, we could silence the `patchelf: cannot find section '.interp'. The input file is most likely statically linked` messages for the `--print-interpreter` call.
