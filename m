From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: add version check to passthru.tests
Date: Sat, 24 Apr 2021 23:53:43 +0000
Message-ID: <119636.rc619724781@nixpkgs.nixlore.dev>
In-Reply-To: <119636.patch.4fe52810ad52@nixpkgs.nixlore.dev>
References: <119636@nixpkgs.nixlore.dev> <119636.patch.4fe52810ad52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119636#discussion_r619724781
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
> @@ -15,6 +20,11 @@ buildGoModule rec {
>  
>    subPackages = [ "weed" ];
>  
> +  passthru.tests.check-version = runCommand "weed-version" {} ''
> +    ${seaweedfs}/bin/weed version | grep -Fw ${version}
> +    mkdir $out

```suggestion
    touch $out
```
i feel like a file is less resources than a directory, but the file might be in a directory, so it's 2 inodes instead of 1. not sure what makes more sense here and it probably don't make much difference. feel free to ignore
