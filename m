From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: avoid texinfo dependency during bootstrap
Date: Fri, 13 Jan 2023 21:58:32 +0000
Message-ID: <210132.rc1070104893@nixpkgs.nixlore.dev>
In-Reply-To: <210132.patch.1d5a8a5e43e5@nixpkgs.nixlore.dev>
References: <210132@nixpkgs.nixlore.dev> <210132.patch.1d5a8a5e43e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210132#discussion_r1070104893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -113,7 +112,6 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [

```suggestion
  # texinfo was removed here in https://github.com/NixOS/nixpkgs/pull/210132
  # to reduce rebuilds during stdenv bootstrap.  Please don't add it back without
  # checking the impact there first.
  nativeBuildInputs = [
```
