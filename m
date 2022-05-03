From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Tue, 03 May 2022 14:50:40 +0000
Message-ID: <169966.rc863864886@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r863864886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,343 @@
> [...]
> +    name = "vmware-unpack-env";
> +    targetPkgs = pkgs: [ zlib ];
> +  };
> +  gdbm3 = gdbm.overrideAttrs (old: rec {
> +    version = "1.8.3";
> +
> +    src = fetchurl {
> +      url = "mirror://gnu/gdbm/${old.pname}-${version}.tar.gz";

```suggestion
      url = "mirror://gnu/gdbm/gdbm-${version}.tar.gz";
```
