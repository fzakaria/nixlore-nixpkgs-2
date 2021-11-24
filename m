From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtools: Fix aarch64-darwin build
Date: Wed, 24 Nov 2021 06:18:10 +0000
Message-ID: <147221.rc755729904@nixpkgs.nixlore.dev>
In-Reply-To: <147221.patch.d051071e2079@nixpkgs.nixlore.dev>
References: <147221@nixpkgs.nixlore.dev> <147221.patch.d051071e2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147221#discussion_r755729904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dtools/default.nix b/pkgs/development/tools/dtools/default.nix
> @@ -1,34 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:0rdfk3mh3fjrb0h8pr8skwlq6ac9hdl1fkrkdl7n1fa2806b740b";
> +    name = "dtools";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/dlang/tools/pull/441.patch"; # Fix LDC arm64 build

More stable url:

```suggestion
      # part of https://github.com/dlang/tools/pull/441
      url = "https://github.com/dlang/tools/commit/6c6a042d1b08e3ec1790bd07a7f69424625ee866.patch"; # Fix LDC arm64 build
```
