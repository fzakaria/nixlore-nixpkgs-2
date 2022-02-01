From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Tue, 01 Feb 2022 17:27:33 +0000
Message-ID: <156113.rc796831656@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc796819653@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc796819653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r796831656
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    # skip including the JS SPA, which is difficult to build
> +    sed -i '/go:/d' ui/assets.go
> +  '';
> +
> +  ldflags = [
> +    "-s -w -X main.version=v${version}"

Suggestion amended, thanks!
