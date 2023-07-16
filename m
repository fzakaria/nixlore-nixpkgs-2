From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebpf-verifier: init at 2023-07-15
Date: Sun, 16 Jul 2023 13:31:15 +0000
Message-ID: <243651.rc1264685481@nixpkgs.nixlore.dev>
In-Reply-To: <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
References: <243651@nixpkgs.nixlore.dev> <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243651#discussion_r1264685481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ebpf-verifier/default.nix b/pkgs/tools/networking/ebpf-verifier/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "vbpf";
> +    repo = "ebpf-verifier";
> +    # no major release yet
> +    rev = "de14d3aa3cd2845b621faf32b599766a66e158cf";
> +    hash = "sha256-gnxB8ZLbTyIYpd61T57LPKFm1MHufeVEq/qN9pu2Vpk=";
> +    fetchSubmodules = true;

Given that `hash` is determined by all the other parameters, it is better to put it as the last one.

```suggestion
    fetchSubmodules = true;
    hash = "sha256-gnxB8ZLbTyIYpd61T57LPKFm1MHufeVEq/qN9pu2Vpk=";
```
