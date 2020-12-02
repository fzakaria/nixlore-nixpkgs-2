From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Wed, 02 Dec 2020 17:20:20 +0000
Message-ID: <105071.rc534343993@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc533983483@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc533983483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r534343993
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # extracted from /hack/test-unit.sh
> +  checkPhase = ''
> +    go test "$(go list ./... | grep -v yaml.v2)"
> +  '';
> +
> +  preFixup = ''
> +    rm $out/bin/ytt-lambda-website

Setting subPackages to `cmd/ytt` has the effect of only building the desired command. We can't run any tests this way, but overall it's faster.

I'm fine with doing it this way and only tried to include tests since they were erroring.
