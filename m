From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Wed, 24 May 2023 15:27:56 +0000
Message-ID: <232631.rc1204392232@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1202287280@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1202287280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1204392232
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname appname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pbek";
> +    repo = "loganalyzer";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

There is hardly any difference, qmarkdowntextedit is very small.
Before I have created and used a source file with all the code in it, but @natsukium was against it, so we settled on using the submodule (which is fine with me). The submodule code is part of the code. There are no other external dependencies (other than Qt).
Ripping that out means the qmake project file and some source code files need patching...
