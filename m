From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Fri, 26 Aug 2022 12:46:59 +0000
Message-ID: <188265.rc956006766@nixpkgs.nixlore.dev>
In-Reply-To: <188265.r1086895716@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.r1086895716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r956006766
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/holochain-launcher-bin/default.nix b/pkgs/applications/misc/holochain-launcher-bin/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  preFixup = ''
> +    patchelf --add-needed "libappindicator3.so" "$out/bin/holochain-launcher"
> +  '';
> +
> +  unpackCmd = "dpkg-deb -x $curSrc source";
> +
> +  installPhase = "mv usr $out";

It is more of a recommendation, but could you please set this in the following order:
- unpackCmd
- installPhase
- preFixup
