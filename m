From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 17:56:06 +0000
Message-ID: <102763.rc520007539@nixpkgs.nixlore.dev>
In-Reply-To: <102763.rc519837925@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.rc519837925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r520007539
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -49,6 +51,8 @@ in rustPlatform.buildRustPackage {
>    pname = "tree-sitter";
>    inherit src version cargoSha256;
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

@NickHu sorry I didn't clarify earlier, this is how I've normally seen this accomplished:
* add a parameter called `Security` at the top of `tree-sitter/default.nix`
* set `buildInputs = lib.optionals stdenv.isDarwin [ Security ];` in `tree-sitter/default.nix`
* update `top-level/all-packages.nix` with:

```
tree-sitter = callPackage ../development/tools/parsing/tree-sitter {
   inherit (darwin.apple_sdk.frameworks) Security;
};
```

You can ping me when the change is made and I can test that it builds on macOS :)
