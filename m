From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add patch to fix 9p support on Darwin
Date: Wed, 06 Jul 2022 17:42:38 +0000
Message-ID: <180221.rc915103114@nixpkgs.nixlore.dev>
In-Reply-To: <180221.patch.b0bffdd36fc2@nixpkgs.nixlore.dev>
References: <180221@nixpkgs.nixlore.dev> <180221.patch.b0bffdd36fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180221#discussion_r915103114
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -115,8 +115,13 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.com/raboof/qemu/-/commit/3fb5e8fe4434130b1167a995b2a01c077cca2cd5.patch";
>        sha256 = "sha256-evzrN3i4ntc/AFG0C0rezQpQbWcnx74nXO+5DLErX8o=";
>      })
> +    # fix 9p on macOS host, landed in master
> +    (fetchpatch {
> +      url = "https://gitlab.com/raboof/qemu/-/commit/f5643914a9e8f79c606a76e6a9d7ea82a3fc3e65.patch";

```suggestion
      url = "https://gitlab.com/qemu/qemu/-/commit/f5643914a9e8f79c606a76e6a9d7ea82a3fc3e65.patch";
```

Since this patch has been applied upstream, we should be fetching it from upstream, not some fork.
