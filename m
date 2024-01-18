From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Thu, 18 Jan 2024 08:10:21 +0000
Message-ID: <244417.rc1457069493@nixpkgs.nixlore.dev>
In-Reply-To: <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1457069493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,61 +2,56 @@
> [...]
>      DarwinTools
>    ];
>  
> -  buildInputs = [
> -    openssl
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    libusb1
> +  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
```
