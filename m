From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 7.3.1 -> 7.4.1
Date: Mon, 05 Sep 2022 14:10:16 +0000
Message-ID: <189759.rc962947107@nixpkgs.nixlore.dev>
In-Reply-To: <189759.patch.fca3ab75121a@nixpkgs.nixlore.dev>
References: <189759@nixpkgs.nixlore.dev> <189759.patch.fca3ab75121a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189759#discussion_r962947107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -23,13 +23,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Taiko2k";
>      repo = "TauonMusicBox";
>      rev = "v${version}";
> -    sha256 = "sha256-g3mRVPOXU3N+MApLaHAAIIsVuVv2GeB1Nj//8tuS0oI=";
> +    sha256 = "sha256-pat6vkxeAOsh2OmnMreBAhG3AtvrXCCusCO/N1Z4Iy4=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    sha256 = "sha256-pat6vkxeAOsh2OmnMreBAhG3AtvrXCCusCO/N1Z4Iy4=";
```
since it influences the hash but more important we should use our, not vendored versions of those libraries. I just did a quick check and we should have them in nixpkgs already.
