From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src-cli: init at 4.5.0
Date: Wed, 14 Dec 2022 06:55:10 +0000
Message-ID: <205931.rc1048079656@nixpkgs.nixlore.dev>
In-Reply-To: <205931.patch.530e9ee1e918@nixpkgs.nixlore.dev>
References: <205931@nixpkgs.nixlore.dev> <205931.patch.530e9ee1e918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205931#discussion_r1048079656
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/src-cli/default.nix b/pkgs/development/tools/misc/src-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "src-cli";
> +  version = "4.3.0";
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;
> +    rev = "${version}";
> +    sha256 = "sha256-mhQdmfObeR7obd+o3emBf1GXIqVZAZCFNQGsG1a06+I=";
> +  };

Kind of opinionated...but something like is more aligned with the current style.

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
  pname = "src-cli";
  version = "4.3.0";

  src = fetchFromGitHub {
    owner = "sourcegraph";
    repo = "src-cli";
    rev = "${version}";
    sha256 = "sha256-mhQdmfObeR7obd+o3emBf1GXIqVZAZCFNQGsG1a06+I=";
  };
```
