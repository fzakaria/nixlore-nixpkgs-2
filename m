From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 14:05:45 +0000
Message-ID: <188272.rc958529082@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958484766@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958484766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958529082
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +    in
> +    (
> +      if hasAttr goAttr pkgs then pkgs.${goAttr}
> +      else trace "go.mod specified Go version ${goVersion} but doesn't exist. Falling back to ${pkgs.go.version}." pkgs.go
> +    )
> +  ));
> +
> +  # Strip the rubbish that Go adds to versions, and fall back to a version based on the date if it's a placeholder value

IIRC it can show up with `+incompatible` even if the project has a `go.mod` as long as there is a mismatch between the module name e.g. `github.com/xyz/xyz` and the tag e.g. `v2.0.3`, to fix it the go.mod needs to be changed to `github.com/xyz/xyz/v2`

https://stackoverflow.com/questions/59587606/invalid-version-incompatible-suffix-not-allowed-module-contains-a-go-mod-file
