From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: add version check to passthru.tests
Date: Sat, 24 Apr 2021 23:50:36 +0000
Message-ID: <119636.rc619724617@nixpkgs.nixlore.dev>
In-Reply-To: <119636.patch.4fe52810ad52@nixpkgs.nixlore.dev>
References: <119636@nixpkgs.nixlore.dev> <119636.patch.4fe52810ad52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119636#discussion_r619724617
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

```suggestion
  passthru.tests.check-version = runCommand "weed-version" { meta.timeout = 3; } ''
```
add timeout for hydra
