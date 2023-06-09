From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-5_0: 5.0.7 -> 5.0.18
Date: Fri, 09 Jun 2023 19:31:31 +0000
Message-ID: <232301.rc1224687692@nixpkgs.nixlore.dev>
In-Reply-To: <232301.rc1222614866@nixpkgs.nixlore.dev>
References: <232301@nixpkgs.nixlore.dev> <232301.rc1222614866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232301#discussion_r1224687692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
> @@ -6,22 +6,24 @@ let
> [...]
>  in
>  buildMongoDB {
>    version = variants.version;
>    sha256 = variants.sha256;
>    patches = [
>      ./forget-build-dependencies-4-4.patch
>      ./asio-no-experimental-string-view-4-4.patch
> -    ./fix-build-with-boost-1.79-5_0.patch

I think it is better if we keep the linux/darwin differences in one place and not behind multiple conditions.
