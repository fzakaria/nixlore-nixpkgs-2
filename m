From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseq2json: init at 2018-04-28
Date: Mon, 08 Feb 2021 19:37:06 +0000
Message-ID: <112416.rc572316603@nixpkgs.nixlore.dev>
In-Reply-To: <112416.patch.fbc669e12f62@nixpkgs.nixlore.dev>
References: <112416@nixpkgs.nixlore.dev> <112416.patch.fbc669e12f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112416#discussion_r572316603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aseq2json/default.nix b/pkgs/os-specific/linux/aseq2json/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "8572e6313a0d7ec95492dcab04a46c5dd30ef33a";
> +    sha256 = "LQ9LLVumi3GN6c9tuMSOd1Bs2pgrwrLLQbs5XF+NZeA=";
> +  };
> +in
> +  stdenv.mkDerivation {
> +    pname = "aseq2json";
> +    version = "git";
> +    src = "${repository}/aseq2json";

```suggestion
stdenv.mkDerivation rec {
  pname = "aseq2json";
  version = "unstable-XXXX-XX-XX";
    
  repository = fetchFromGitHub {
    owner = "google";
    repo = "midi-dump-tools";
    rev = "8572e6313a0d7ec95492dcab04a46c5dd30ef33a";
    sha256 = "LQ9LLVumi3GN6c9tuMSOd1Bs2pgrwrLLQbs5XF+NZeA=";
  };
    
    sourceRoot = "aseq2json";
```
