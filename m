From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.5.2 -> 1.6.0
Date: Fri, 04 Mar 2022 12:13:55 +0000
Message-ID: <162761.rc819520153@nixpkgs.nixlore.dev>
In-Reply-To: <162761.patch.b489e63c3c62@nixpkgs.nixlore.dev>
References: <162761@nixpkgs.nixlore.dev> <162761.patch.b489e63c3c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162761#discussion_r819520153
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

This can be resolved by updating the list of removed files to
```
    rm pkg/cosign/tuf/client_test.go # Require network access
    rm cmd/cosign/cli/fulcio/fulcioroots/fulcioroots_test.go # Require network access
    rm pkg/cosign/tlog_test.go # Require network access
```
