From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slsa-verifier: init at 2.0.1
Date: Sat, 11 Mar 2023 15:54:54 +0000
Message-ID: <220670.rc1133112479@nixpkgs.nixlore.dev>
In-Reply-To: <220670.patch.b8dc60372462@nixpkgs.nixlore.dev>
References: <220670@nixpkgs.nixlore.dev> <220670.patch.b8dc60372462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220670#discussion_r1133112479
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/slsa-verifier/default.nix b/pkgs/tools/security/slsa-verifier/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  GO111MODULE = "on";
> +  GOFLAGS = "-trimpath";
> +
> +  subPackages = [ "./cli/slsa-verifier" ];
> +
> +  tags = [ "netgo" ];
> +
> +  ldflags = [ "-s" "-w" "-buildid=" "-X sigs.k8s.io/release-utils/version.gitVersion=${version}" ];

```suggestion
  ldflags = [ 
    "-s"
    "-w" 
    "-buildid=" 
    "-X sigs.k8s.io/release-utils/version.gitVersion=${version}" 
  ];
```
