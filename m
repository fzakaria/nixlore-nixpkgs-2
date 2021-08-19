From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] imapsync: 1.727 -> 2.140
Date: Thu, 19 Aug 2021 00:56:15 +0000
Message-ID: <128462.rc691700345@nixpkgs.nixlore.dev>
In-Reply-To: <128462.patch.ce75072b80cf@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev> <128462.patch.ce75072b80cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462#discussion_r691700345
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -1,10 +1,13 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1a9dpnzmi2lhqwj3skvxl62kc911my0x64x2djqn89cj52c5lhaa";
>    };
>  
>    patchPhase = ''

```suggestion
  patchPhase = ''
    sed -i -e s@/usr@$out@ Makefile
    sed -i '/PAR::Packer/d' INSTALL.d/prerequisites_imapsync
    sed -i '/App::cpanminus/d' INSTALL.d/prerequisites_imapsync
    sed -i '/^test_cpanm$/d' INSTALL.d/prerequisites_imapsync
  '';
```
