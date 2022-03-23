From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Wed, 23 Mar 2022 06:13:33 +0000
Message-ID: <157207.rc832883880@nixpkgs.nixlore.dev>
In-Reply-To: <157207.patch.71c8b3039c03@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.patch.71c8b3039c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r832883880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/libwg.nix b/pkgs/applications/networking/mullvad/libwg.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorSha256 = "qvymWCdJ+GY90W/Fpdp+r1+mTq6O4LyN2Yw/PjKdFm0=";
> +
> +  # XXX: hack to make the ar archive go to the correct place
> +  # This is necessary because passing `-o ...` to `ldflags` does not work
> +  # (this doesn't get communicated everywhere in the chain, apparently, so
> +  # `go` complains that it can't find an `a.out` file).
> +  GOBIN = "${placeholder "out"}/lib";
> +  ldflags = [ "-buildmode=c-archive" ];

```suggestion
  ldflags = [ "-s" "-w" "-buildmode=c-archive" ];
```
