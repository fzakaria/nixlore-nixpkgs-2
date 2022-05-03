From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Tue, 03 May 2022 15:03:29 +0000
Message-ID: <169966.rc863878212@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc863866949@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc863866949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r863878212
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "vmware-modules";
> +  version = "${vmware-workstation.version}-${kernel.version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "mkubecek";
> +    repo = "vmware-host-modules";
> +    rev = "w${vmware-workstation.version}-k5.17";

Not really needed as latest wxxx_k5.17 branch includes all patches that are backwards compatible with previous kernel versions and should compile just fine.
