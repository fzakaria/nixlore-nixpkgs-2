From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Sat, 11 Sep 2021 15:11:33 +0000
Message-ID: <137247.rc706624415@nixpkgs.nixlore.dev>
In-Reply-To: <137247.patch.7453a7983027@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.patch.7453a7983027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r706624415
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    substituteInPlace providers/vendor.conf \
> +      --replace "provider = riseup" "provider = ${provider}"
> +
> +    patchShebangs gui/build.sh
> +    wrapPythonProgramsIn branding/scripts
> +  '';
> +
> +  nativeBuildInputs = [

it seems that most of those inputs are only used for linux.
Could you mark them as optional for linux for now.
https://0xacab.org/leap/bitmask-vpn/-/blob/main/Makefile#L78

I should have time to test on darwin on monday.
(I should be able to make suggestions about the additions. If not, I have no problem in making a PR on your PR).
