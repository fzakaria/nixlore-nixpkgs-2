From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 22:10:16 +0000
Message-ID: <162121.rc816289071@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r816289071
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thumbs/default.nix b/pkgs/tools/misc/thumbs/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +let
> +  version = "0.7.1";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "thumbs";
> +  version = version;

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "thumbs";
  version = "0.7.1";
```
This is more common in nixpkgs, but not really enforced if you dislike `rec`
