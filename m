From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Fri, 16 Dec 2022 00:59:35 +0000
Message-ID: <202714.rc1050275857@nixpkgs.nixlore.dev>
In-Reply-To: <202714.rc1045350612@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.rc1045350612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1050275857
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "nyan";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SFTtech";
> +    repo = "nyan";
> +    rev = "7b5517f8c3c17b1fb2483f6dec882ccb84b70bbb";

Oh I can see now: it lacks a `v` before version. The link should be `https://github.com/SFTtech/nyan/archive/refs/tags/v0.2.tar.gz` according to [release page](https://github.com/SFTtech/nyan/releases/tag/v0.2) assets.

Please try with

```suggestion
    rev = "refs/tags/v${version}";
```
