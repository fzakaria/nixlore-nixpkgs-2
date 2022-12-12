From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Mon, 12 Dec 2022 02:07:23 +0000
Message-ID: <202714.rc1045350612@nixpkgs.nixlore.dev>
In-Reply-To: <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1045350612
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

```suggestion
    rev = "v${version}";
```

Or maybe 

```suggestion
    rev = "refs/tags/${version}"; # because pure ${version} doesn't work
```
