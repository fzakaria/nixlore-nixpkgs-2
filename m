From: "cosarara" <cosarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosemu2: init at git 2020-11-04
Date: Sat, 07 Nov 2020 19:03:14 +0000
Message-ID: <102819.rc519207435@nixpkgs.nixlore.dev>
In-Reply-To: <102819.rc517582800@nixpkgs.nixlore.dev>
References: <102819@nixpkgs.nixlore.dev> <102819.rc517582800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102819#discussion_r519207435
X-GitHub-Login: cosarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosemu2/default.nix b/pkgs/misc/emulators/dosemu2/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  postUnpack = ''
> +        sed -i -e "s|DATE=.*|DATE='Mon, 2 Nov 2020 15:49:15 +0300'|" "$sourceRoot/git-rev.sh"
> +        sed -i -e "s:^}$:  prefix $prefix\n&:g" "$sourceRoot/compiletime-settings"
> +  '';
> +
> +  preConfigure = ''
> +        ./autogen.sh

Fixed!
