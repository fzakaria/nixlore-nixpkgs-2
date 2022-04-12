From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assh: enable tests
Date: Tue, 12 Apr 2022 00:04:56 +0000
Message-ID: <167757.rc847831548@nixpkgs.nixlore.dev>
In-Reply-To: <167757.patch.82841125f551@nixpkgs.nixlore.dev>
References: <167757@nixpkgs.nixlore.dev> <167757.patch.82841125f551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167757#discussion_r847831548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/assh/default.nix b/pkgs/tools/networking/assh/default.nix
> @@ -18,14 +19,14 @@ buildGoModule rec {
> [...]
> -
>    ldflags = [
>      "-s" "-w" "-X moul.io/assh/v2/pkg/version.Version=${version}"
>    ];
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> +  checkInputs = [ ps ];

```suggestion
  checkInputs = lib.optionals stdenv.isDarwin [ ps ];
```
