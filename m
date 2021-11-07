From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: add GCS feature flag
Date: Sun, 07 Nov 2021 04:56:03 +0000
Message-ID: <144610.rc744202604@nixpkgs.nixlore.dev>
In-Reply-To: <144610.patch.8fe861ce77ba@nixpkgs.nixlore.dev>
References: <144610@nixpkgs.nixlore.dev> <144610.patch.8fe861ce77ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144610#discussion_r744202604
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -34,6 +39,7 @@
>  , enableShared ? !stdenv.hostPlatform.isStatic
>  , enableFlight ? !stdenv.isDarwin # libnsl is not supported on darwin
>  , enableS3 ? true
> +, enableGcs ? true

```suggestion
, enableGcs ? !stdenv.isDarwin # google-cloud-cpp is not supported on darwin
```
