From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: init at 0.11.3
Date: Sun, 13 Feb 2022 12:59:40 +0000
Message-ID: <159589.rc805331577@nixpkgs.nixlore.dev>
In-Reply-To: <159589.patch.dbd0e399b23a@nixpkgs.nixlore.dev>
References: <159589@nixpkgs.nixlore.dev> <159589.patch.dbd0e399b23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159589#discussion_r805331577
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3sup/default.nix b/pkgs/applications/networking/cluster/k3sup/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  overrideModAttrs = (_: {
> +    postBuild = ''
> +      substituteInPlace vendor/github.com/alexellis/go-execute/pkg/v1/exec.go \
> +        --replace "/bin/bash" "bash"

```suggestion
        --replace "/bin/bash" "${bash}/bin/bash"
```

And it can be removed from `makeBinPath`.
