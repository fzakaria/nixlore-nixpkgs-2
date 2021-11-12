From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add patch to fix incorrect permissions on samba >= 2.0.5
Date: Fri, 12 Nov 2021 22:54:42 +0000
Message-ID: <145573.rc748629532@nixpkgs.nixlore.dev>
In-Reply-To: <145573.patch.70ad930d2b6f@nixpkgs.nixlore.dev>
References: <145573@nixpkgs.nixlore.dev> <145573.patch.70ad930d2b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145573#discussion_r748629532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -86,6 +86,14 @@ stdenv.mkDerivation rec {
> [...]
>      ./fix-qemu-ga.patch
>      ./9p-ignore-noatime.patch
> +    # Fix qemu writing `smb.conf` incorrectly, breaking
> +    # `-net user,smb=/dir` mounts on samba >= 2.0.5.
> +    # Remove when https://lists.gnu.org/archive/html/qemu-devel/2021-02/msg07156.html is merged and available
> +    (fetchpatch {
> +      name = "net-slirp-Fix-incorrect-permissions-on-samba-2.0.5.patch";
> +      url = "https://github.com/nh2/qemu/commit/de30898a738bd073593d20930496ef63e54d62a3.patch";

```suggestion
      url = "https://github.com/qemu/qemu/commit/de30898a738bd073593d20930496ef63e54d62a3.patch";
```

makes it easier to track when it is merged.
