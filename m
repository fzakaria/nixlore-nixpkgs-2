From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt514.qt3d: fix upstream URL
Date: Sat, 11 Sep 2021 15:56:35 +0000
Message-ID: <137378.rc706629071@nixpkgs.nixlore.dev>
In-Reply-To: <137378.rc706619376@nixpkgs.nixlore.dev>
References: <137378@nixpkgs.nixlore.dev> <137378.rc706619376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137378#discussion_r706629071
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.14/srcs.nix b/pkgs/development/libraries/qt-5/5.14/srcs.nix
> @@ -6,8 +6,8 @@
>    qt3d = {
>      version = "5.14.2";
>      src = fetchurl {
> -      url = "${mirror}/official_releases/qt/5.14/5.14.2/submodules/qt3d-everywhere-src-5.14.2.tar.xz";
> -      sha256 = "9da82f1cc4b7d416d31ec96224c59d221473a48f6e579eef978f7d2e3932c674";
> +      url = "${mirror}/archive/qt/5.14/5.14.2/submodules/qt3d-everywhere-src-5.14.2.tar.xz";
> +      sha256 = "0x6668wjwzcgjzprwmvfiyj76512kp2j8qn93v9idm5pqhf2za4x";

I initially thought sha256 depends on URL. But it does not. Looking at hash length it's just a matter of the default:

```
$ nix hash to-base16 sha256:0x6668wjwzcgjzprwmvfiyj76512kp2j8qn93v9idm5pqhf2za4x
9da82f1cc4b7d416d31ec96224c59d221473a48f6e579eef978f7d2e3932c674
```

Given that hash won't change I'll regenerate all URLs in that file (and keep initial hashes).
