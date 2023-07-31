From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Mon, 31 Jul 2023 18:40:29 +0000
Message-ID: <245677.rc1279730746@nixpkgs.nixlore.dev>
In-Reply-To: <245677@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1279730746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix b/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tar xf ${pname}-${version}/${pname}-kernel-${version}.tar.gz
> +  '';
> +
> +  postPatch = ''
> +    sed -i 's@/sbin/depmod -A@@g' Makefile
> +  '';
> +
> +  sourceRoot = "${pname}-kernel-${version}";

```suggestion
  sourceRoot = "linux-gpib-kernel-${version}";
```
