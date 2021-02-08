From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] cifs-utils: fix for CVE-2020-14342
Date: Mon, 08 Feb 2021 02:32:16 +0000
Message-ID: <110215.rc571748642@nixpkgs.nixlore.dev>
In-Reply-To: <110215.patch.88fd0ec3459d@nixpkgs.nixlore.dev>
References: <110215@nixpkgs.nixlore.dev> <110215.patch.88fd0ec3459d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110215#discussion_r571748642
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cifs-utils/default.nix b/pkgs/os-specific/linux/cifs-utils/default.nix
> @@ -14,6 +14,13 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ kerberos keyutils pam talloc ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://attachments.samba.org/attachment.cgi?id=16148"; # CVE-2020-14342

```suggestion
      name = "CVE-2020-14342.patch";
      url = "https://attachments.samba.org/attachment.cgi?id=16148";
```

Setting the CVE identifier as the patch name enables tools like broken.sh to identify these patches.
