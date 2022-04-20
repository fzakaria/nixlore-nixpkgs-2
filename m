From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Wed, 20 Apr 2022 18:19:59 +0000
Message-ID: <168515.rc854428106@nixpkgs.nixlore.dev>
In-Reply-To: <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev> <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#discussion_r854428106
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,18 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "helm";

```suggestion
  pname = "kubernetes-helm";
```

Application name is clashing:

From top-level:
`kubernetes-helm = callPackage ../applications/networking/cluster/helm { };`
`helm = callPackage ../applications/audio/helm { };`

IMO, the folder should be renamed as well. (But ain't that critical, not as much as the clashing package name.)
