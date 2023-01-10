From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbqn: Fix Darwin No Lib Output
Date: Tue, 10 Jan 2023 19:45:21 +0000
Message-ID: <209947.rc1066244272@nixpkgs.nixlore.dev>
In-Reply-To: <209947.patch.33a435c0dac5@nixpkgs.nixlore.dev>
References: <209947@nixpkgs.nixlore.dev> <209947.patch.33a435c0dac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209947#discussion_r1066244272
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -82,6 +82,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [
>      "out"
> +  ] ++ lib.optional stdenv.isLinux [

```suggestion
  ] ++ lib.optionals stdenv.isLinux [
```
