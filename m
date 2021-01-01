From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Fri, 01 Jan 2021 02:35:43 +0000
Message-ID: <107599.rc550721219@nixpkgs.nixlore.dev>
In-Reply-To: <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r550721219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +    ${ovftoolX86Unpacker}/bin/ovftool-unpacker ./ovftool.bundle -x ovftool
> +    rm -f ovftool.bundle
> +
> +    local extracted=ovftool/vmware-ovftool/
> +    if [ -d "$extracted" ]; then
> +      # Move the directory we care about to ovftool/
> +      mv "$extracted" .
> +      rm -rf ovftool

```suggestion
      rm -r ovftool
```
