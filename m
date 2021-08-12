From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add version 3.2.169 of jx
Date: Thu, 12 Aug 2021 09:19:01 +0000
Message-ID: <131664.rc687538625@nixpkgs.nixlore.dev>
In-Reply-To: <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
References: <131664@nixpkgs.nixlore.dev> <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131664#discussion_r687538625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/v3.nix b/pkgs/applications/networking/cluster/jx/v3.nix
> @@ -0,0 +1,20 @@
> [...]
> +    subPackages = [ "cmd" ];
> +    buildFlagsArray = [
> +      "-ldflags= -X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}
> +      -X github.com/jenkins-x/jx/pkg/cmd/version.Revision=${rev}
> +      -X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
> +      ];
> +    postInstall = [ "mv $out/bin/cmd $out/bin/jx" ];
> +  }

```suggestion
  callPackage ./jx.nix {
    pname = "jx-3";
    version = "3.2.169";
    sha256 = "09fa5z7id3b44pp7yc8qiyr45cpzzgqqsa1zdv8bxhmg38ygbv17";
    vendorSha256 = "06gm4kqldnm9w484d5c5563m3fdr9arry8jxprhy0x1jjsssbdc9";
    subPackages = [ "cmd" ];
    ldflags = [
      "-X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}"
      "-X github.com/jenkins-x/jx/pkg/cmd/version.Revision=v${rev}"
      "-X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
    ];
    postInstall = [ "mv $out/bin/cmd $out/bin/jx" ];
  }
```

ldflags can also be movedto the common file.
