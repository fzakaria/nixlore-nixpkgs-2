From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Fri, 27 Oct 2023 10:14:51 +0000
Message-ID: <259901.rc1374362202@nixpkgs.nixlore.dev>
In-Reply-To: <259901.patch.e29677c5187b@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.patch.e29677c5187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1374362202
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
> @@ -1,49 +1,70 @@
> [...]
> +    vendorHash = "sha256-fXzxT7KBi/WT2A5PEIx+B+UG4HWEbMPMsashVQsXdmU=";
>  
> -  linux = appimageTools.wrapType2 rec {
> -    inherit pname version src meta;
> +    nativeBuildInputs = [ pkg-config ];
>  
> -    extraPkgs = p: [ p.ayatana-ido p.libayatana-appindicator p.libayatana-indicator p.libdbusmenu p.libepoxy ];
> +    buildInputs = [ libayatana-appindicator.dev ];

There's no need to be manually choosing the `.dev` output here: https://nixos.org/manual/nixpkgs/unstable/#sec-multiple-outputs-using-split-packages

`lib.getDev` should have been used as well, `.dev` can break if the package ever switches to a single output.
