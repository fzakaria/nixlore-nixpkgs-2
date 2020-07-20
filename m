From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Mon, 20 Jul 2020 13:07:30 +0000
Message-ID: <93526.rc457365627@nixpkgs.nixlore.dev>
In-Reply-To: <93526.patch.3447d8ce1a3f@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.patch.3447d8ce1a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r457365627
X-GitHub-Login: zowoq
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

We might be able to drop this and `yq-go` by using `SKIP_GO_VERSION_CHECK`?

https://github.com/kata-containers/runtime/blob/master/Makefile#L15
https://github.com/kata-containers/runtime/blob/master/golang.mk#L17
