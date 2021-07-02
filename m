From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Fri, 02 Jul 2021 13:58:14 +0000
Message-ID: <128984.rc663033922@nixpkgs.nixlore.dev>
In-Reply-To: <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r663033922
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "lighthouse";
> +  version = "1.4.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/sigp/lighthouse.git";

Use `fetchFromGitHub`:

```suggestion
  src = fetchFromGitHub {
    owner = "sigp";
    repo = pname;
```

(make sure you change the hash below).
