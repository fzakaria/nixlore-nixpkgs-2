From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: init at 1.0.115
Date: Wed, 14 Jun 2023 16:40:23 +0000
Message-ID: <237747.rc1229901272@nixpkgs.nixlore.dev>
In-Reply-To: <237747.patch.5b4a509dbb66@nixpkgs.nixlore.dev>
References: <237747@nixpkgs.nixlore.dev> <237747.patch.5b4a509dbb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237747#discussion_r1229901272
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go-ios/default.nix b/pkgs/tools/misc/go-ios/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    # do not build this (does not work)
> +    rm -rf restapi
> +
> +    # remove these tests, as they fail
> +    find . -name '*_integration_test.go' -delete
> +    rm ios/testmanagerd/xcuitestrunner_test.go
> +  '';

```suggestion
  excludedPackages = [
    "restapi"
  ];

  checkFlags = [
    "-tags=fast"
  ];
```

Upstream flags those integration/failing tests with build tags, which we can re-use :)
