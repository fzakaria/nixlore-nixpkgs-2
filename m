From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlx-cli: 0.5.11 -> 0.5.13
Date: Sat, 21 May 2022 03:07:14 +0000
Message-ID: <173507.rc878634640@nixpkgs.nixlore.dev>
In-Reply-To: <173507.patch.61e1418f8aff@nixpkgs.nixlore.dev>
References: <173507@nixpkgs.nixlore.dev> <173507.patch.61e1418f8aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173507#discussion_r878634640
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -20,6 +20,12 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = lib.optionals stdenv.isLinux [ openssl ]
>      ++ lib.optionals stdenv.isDarwin [ SystemConfiguration CoreFoundation Security libiconv ];
>  
> +  passthru.tests.version = testVersion {
> +    package = sqlx-cli;
> +    command = "sqlx --version";
> +    inherit version;

Should work without this. :thinking: 

```suggestion
```
