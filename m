From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Mon, 08 May 2023 19:58:06 +0000
Message-ID: <225735.rc1187837801@nixpkgs.nixlore.dev>
In-Reply-To: <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1187837801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -22,19 +20,32 @@ ocamlPackages.buildDunePackage {
> [...]
> +    sha256 = "sha256-LrDP3IX+UARUN98O8yP7lbyWGg2JT7+MtJumW00IiYw=";
>    };
>  
>    buildInputs = with ocamlPackages; [
>      base64
> -    camomile
> +    camlp-streams
> +    (import ./camomile-2_0_0.nix { inherit lib ocamlPackages fetchFromGitHub; })

```suggestion
    (callPackage./camomile-2_0_0.nix { })
```
