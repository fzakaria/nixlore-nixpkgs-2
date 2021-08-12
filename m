From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add version 3.2.169 of jx
Date: Thu, 12 Aug 2021 09:17:42 +0000
Message-ID: <131664.rc687537653@nixpkgs.nixlore.dev>
In-Reply-To: <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
References: <131664@nixpkgs.nixlore.dev> <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131664#discussion_r687537653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/v2.nix b/pkgs/applications/networking/cluster/jx/v2.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-kwcmZSOA26XuSgNSHitGaMohalnLobabXf4z3ybSJtk=";
> +    vendorSha256 = "1f2gdjg3ss54i0dk4ws8p0r0c48i4lcs038m4yb4qx4113sckh4g";
> +    subPackages = [ "cmd/jx" ];
> +    buildFlagsArray = [
> +      "-ldflags= -X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}
> +      -X github.com/jenkins-x/jx/pkg/cmd/version.Revision=${rev}
> +      -X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
> +      ];

```suggestion
  ldflags = [
    "-X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}"
    "-X github.com/jenkins-x/jx/pkg/cmd/version.Revision=v${rev}"
    "-X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
  ];
```
