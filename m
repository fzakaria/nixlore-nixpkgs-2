From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Sun, 02 Jan 2022 16:28:17 +0000
Message-ID: <149873.rc777230135@nixpkgs.nixlore.dev>
In-Reply-To: <149873.patch.1e674af07ccb@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev> <149873.patch.1e674af07ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#discussion_r777230135
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-linter/default.nix b/pkgs/development/tools/kube-linter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "stackrox";
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "GUDrUEBorV4/ZqPnfNYcsbW4Zr1LpS3yL+4OgxFbTOk=";
> +  };
> +
> +  vendorSha256 = "xGghTP9thICOGIfc5VPJK06DeXfLiTckwa4nXv83/P8=";
> +

Setting version, which can than be used with `testVersion`and `kube-linter` in inputs:
```suggestion

    ldflags = [
      "-s" "-w" "-X golang.stackrox.io/kube-linter/internal/version.version=${version}"
    ];

  passthru.tests.version = testVersion {
    package = kube-linter;
    command = "kube-linter version";
  };

```
