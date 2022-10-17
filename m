From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coldsnap: init at 0.4.2
Date: Mon, 17 Oct 2022 18:10:40 +0000
Message-ID: <196035.rc997368103@nixpkgs.nixlore.dev>
In-Reply-To: <196035.patch.2499446e9ece@nixpkgs.nixlore.dev>
References: <196035@nixpkgs.nixlore.dev> <196035.patch.2499446e9ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196035#discussion_r997368103
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/coldsnap/default.nix b/pkgs/tools/admin/coldsnap/default.nix
> @@ -0,0 +1,30 @@
> +{ openssl
> +, pkg-config
> +, rustPlatform
> +, fetchFromGitHub
> +, lib

It's better to keep this convention as it's used pretty much everywhere in Nixpkgs.
```suggestion
{ lib
, rustPlatform
, fetchFromGitHub
, openssl
, pkg-config
```
You should also add the `Security` input so that this package can be built on Darwin, currently it [does not](https://github.com/NixOS/nixpkgs/pull/196035/checks?check_run_id=8938765063).
