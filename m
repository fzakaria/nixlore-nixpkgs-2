From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 05:47:50 +0000
Message-ID: <185503.rc939611059@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r939611059
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lighthouse";
> +  version = "v2.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sigp";
> +    repo = pname;
> +    rev = version;

```suggestion
  version = "2.5.1";

  src = fetchFromGitHub {
    owner = "sigp";
    repo = pname;
    rev = "v${version}";
```
