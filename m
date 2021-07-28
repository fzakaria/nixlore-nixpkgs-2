From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-compute-engine: 20190124 -> 20200113.0
Date: Wed, 28 Jul 2021 12:45:08 +0000
Message-ID: <131761.rc678265333@nixpkgs.nixlore.dev>
In-Reply-To: <131761.patch.52eaee68afb2@nixpkgs.nixlore.dev>
References: <131761@nixpkgs.nixlore.dev> <131761.patch.52eaee68afb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131761#discussion_r678265333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
> @@ -8,21 +8,81 @@
> [...]
> +  guest-configs = stdenv.mkDerivation {
> +    pname = "guest-configs";
> +    version = "20210702.00";
> +
> +    src = fetchFromGitHub {
> +      owner = "GoogleCloudPlatform";
> +      repo = "guest-configs";
> +      rev = "20210702.00";

```suggestion
  guest-configs = stdenv.mkDerivation rec {
    pname = "guest-configs";
    version = "20210702.00";

    src = fetchFromGitHub {
      owner = "GoogleCloudPlatform";
      repo = "guest-configs";
      rev = version;
```
