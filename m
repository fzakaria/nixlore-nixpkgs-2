From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-alpha.24 -> 1.0.0-alpha.31
Date: Thu, 07 Jan 2021 13:28:03 +0000
Message-ID: <108506.rc553326145@nixpkgs.nixlore.dev>
In-Reply-To: <108506.rc552600066@nixpkgs.nixlore.dev>
References: <108506@nixpkgs.nixlore.dev> <108506.rc552600066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108506#discussion_r553326145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -1,26 +1,28 @@
>  { stdenv
> +, darwin

That is even worse. Please do something like
```
a = callPackages ../ {
  inherit (darwin.apple_sdk.frameworks) Security;
};
```

in top-level.
