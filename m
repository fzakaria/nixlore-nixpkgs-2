From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: 1.2 -> 2.0
Date: Wed, 02 Feb 2022 09:45:11 +0000
Message-ID: <157761.rc797427752@nixpkgs.nixlore.dev>
In-Reply-To: <157761.patch.653a3e4ed053@nixpkgs.nixlore.dev>
References: <157761@nixpkgs.nixlore.dev> <157761.patch.653a3e4ed053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157761#discussion_r797427752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/amazon-ec2-utils/default.nix b/pkgs/tools/admin/amazon-ec2-utils/default.nix
> @@ -2,36 +2,56 @@
> [...]
> -    cp ec2-metadata $out/bin/
> -    cp ec2udev-vbd $out/bin/
> -    cp ec2udev-vcpu $out/bin/
> +  postFixup = ''
> +    for i in $out/etc/udev/rules.d/*.rules $out/lib/udev/rules.d/*.rules ; do
> +      substituteInPlace "$i" \
> +        --replace '/usr/sbin' "$out/bin"
> +      substituteInPlace "$i" \

```suggestion
        --replace '/usr/sbin' "$out/bin" \
```
