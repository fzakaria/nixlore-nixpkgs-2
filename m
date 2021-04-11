From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv-4: 4.3.0 -> 4.5.2
Date: Sun, 11 Apr 2021 23:07:37 +0000
Message-ID: <119193.rc611258682@nixpkgs.nixlore.dev>
In-Reply-To: <119193.patch.cab40572d709@nixpkgs.nixlore.dev>
References: <119193@nixpkgs.nixlore.dev> <119193.patch.cab40572d709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119193#discussion_r611258682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -1,91 +1,133 @@
> [...]
> -    files = let name = platform : "ippicv_2019_${platform}_general_20180723.tgz"; in
> +    src = fetchFromGitHub
> +      {
> +        owner = "opencv";
> +        repo = "opencv_3rdparty";
> +        rev = "a56b6ac6f030c312b2dce17430eef13aed9af274";
> +        sha256 = "1msbkc3zixx61rcg6a04i1bcfhw1phgsrh93glq1n80hgsk3nbjq";
> +      } + "/ippicv";

```suggestion
    src = fetchFromGitHub {
      owner = "opencv";
      repo = "opencv_3rdparty";
      rev = "a56b6ac6f030c312b2dce17430eef13aed9af274";
      sha256 = "1msbkc3zixx61rcg6a04i1bcfhw1phgsrh93glq1n80hgsk3nbjq";
    } + "/ippicv";
```
