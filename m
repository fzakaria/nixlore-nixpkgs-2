From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Tue, 31 Aug 2021 12:13:56 +0000
Message-ID: <131618.rc699262604@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc698783911@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc698783911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r699262604
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -315,12 +358,15 @@ stdenv.mkDerivation {
> [...]
> +    ++ lib.optionals (withHomed || withCryptsetup) [ libfido2 ]
> +    ++ lib.optionals withLibBPF [ libbpf ]
>    ;
>  
>    #dontAddPrefix = true;
>  
>    mesonFlags = [
> +    # "-Dversion-tag=${version}" FIXME: add this on the next rebuild

I set that option and confirmed `systemctl --version` shows the minor version:

```
systemd 249 (249.4)
+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL -ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB -ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified
```
