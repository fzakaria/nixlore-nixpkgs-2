From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-5_0: 5.0.7 -> 5.0.18
Date: Thu, 08 Jun 2023 08:03:25 +0000
Message-ID: <232301.rc1222614866@nixpkgs.nixlore.dev>
In-Reply-To: <232301.patch.64bc856b5829@nixpkgs.nixlore.dev>
References: <232301@nixpkgs.nixlore.dev> <232301.patch.64bc856b5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232301#discussion_r1222614866
X-GitHub-Login: Et7f3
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

```nix
  ] ++ (lib.optionals !stdenv.isLinux [
     ./fix-build-with-boost-1.79-5_0.patch
  ]) ++ lib.optionals stdenv.isLinux [
     ./fix-build-with-boost-1.79-5_0-linux.patch
  ]) ++ [
```

If we want to avoid rebuild we need to preserve same order and I think the same name (at least for darwin). I haven't tested but I think OfBorg will remove the Darwin rebuild. You will need to rename the Darwin path.
