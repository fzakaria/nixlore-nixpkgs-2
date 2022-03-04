From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.5.2 -> 1.6.0
Date: Fri, 04 Mar 2022 13:49:06 +0000
Message-ID: <162761.rc819583753@nixpkgs.nixlore.dev>
In-Reply-To: <162761.rc819520153@nixpkgs.nixlore.dev>
References: <162761@nixpkgs.nixlore.dev> <162761.rc819520153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162761#discussion_r819583753
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -2,29 +2,48 @@
> [...]
> +  ];
> +
> +  postBuild = ''
> +    # cmd/cosign/webhook should be called cosigned
> +    mv $GOPATH/bin/{webhook,cosigned}
> +  '';
> +
> +  # tests currently hang part way through

Yup sorry, I did not test with `cosigned`. The minimal list is 
```
    rm cmd/cosign/cli/fulcio/fulcioroots/fulcioroots_test.go # Require network access
    rm pkg/cosign/kubernetes/webhook/validator_test.go # Require network access
    rm pkg/cosign/tlog_test.go # Require network access
    rm pkg/cosign/tuf/client_test.go # Require network access
```

The two signer_test.go files succeed now (or I disabled them incorrectly on previous updates :/ ).

> How did you go about debugging it?

Go has a test timeout of 10 minutes so after some time you will get an helpful error message telling you which test block. To debug quickly I temporarily edit the checkPhase in pkgs/development/go-modules/generic/default.nix to something like this:
```
    checkPhase = args.checkPhase or ''
      runHook preCheck

      for pkg in $(getGoDirs test); do
        buildGoDir 'test -timeout=10s' $checkFlags "$pkg"
      done

      runHook postCheck
    '';
```
