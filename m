From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telepresence: fix build
Date: Wed, 08 Jul 2020 20:30:36 +0000
Message-ID: <92743.rc451807781@nixpkgs.nixlore.dev>
In-Reply-To: <92743.patch.258bebd31de6@nixpkgs.nixlore.dev>
References: <92743@nixpkgs.nixlore.dev> <92743.patch.258bebd31de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92743#discussion_r451807781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -8,6 +8,7 @@ let
>        url = "https://github.com/datawire/sshuttle.git";
>        rev = "32226ff14d98d58ccad2a699e10cdfa5d86d6269";
>        sha256 = "1q20lnljndwcpgqv2qrf1k0lbvxppxf98a4g5r9zd566znhcdhx3";
> +      deepClone = true;

You should be able to just add a 
```
preBuild = ''
  export SETUPTOOLS_SCM_PRETEND_VERSION="${version}"
'';
```
