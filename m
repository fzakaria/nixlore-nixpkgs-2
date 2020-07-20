From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Mon, 20 Jul 2020 13:15:15 +0000
Message-ID: <93526.rc457371469@nixpkgs.nixlore.dev>
In-Reply-To: <93526.rc457365627@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.rc457365627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r457371469
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kata-containers/default.nix b/pkgs/applications/virtualization/kata-containers/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +    nativeBuildInputs = [ yq-go go ];
> +
> +    inherit setSourceRoot makeFlags;
> +
> +    patchPhase = ''
> +      substituteInPlace Makefile --replace '-i -o' '-o'
> +      substituteInPlace golang.mk --replace '$(GOPATH)/bin/yq' '${yq-go}/bin/yq'

I can confirm this works, implemented suggested change.
