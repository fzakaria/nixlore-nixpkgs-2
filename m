From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Thu, 25 Aug 2022 18:25:56 +0000
Message-ID: <173225.rc955289228@nixpkgs.nixlore.dev>
In-Reply-To: <173225.rc950957498@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.rc950957498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r955289228
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, libuuid
> +, openjdk11
> +, gperftools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Surelog";
> +  version = "2022.05.15";

I now got upstream to create a tag so the following should now work:

```
  pname = "surelog";
  version = "v1.36";

  src = fetchFromGitHub {
    owner = "chipsalliance";
    repo = "Surelog";
    rev = version;
    hash = "sha256-gMxpnSsJTXmg2VU7mQcw1J40OuqW6oo9/sGplLgV0ho=";
    fetchSubmodules = true;
  };
```
