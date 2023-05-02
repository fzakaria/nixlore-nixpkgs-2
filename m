From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:38:58 +0000
Message-ID: <228422.rc1182723808@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1182692831@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1182692831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182723808
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,176 @@
> [...]
> +            SupplementaryGroups = optionals (usesDocker) [
> +              "docker"
> +            ] ++ optionals (usesPodman) [
> +              "podman"
> +            ];
> +          } // optionalAttrs (instance.tokenFile != null) {
> +            LoadCredential = "tokenenv:${instance.tokenFile}";
> +            EnvironmentFile = "$CREDENTIALS_DIRECTORY/tokenenv";

Tested in a nixos-shell and could not get it to work.
No idea why.

```
[root@nixos:~]# systemctl --version
systemd 253 (253.2)
+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY +P11KIT -QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified
```
