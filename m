From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.9 -> 1.1.11
Date: Tue, 08 Jun 2021 04:58:35 +0000
Message-ID: <126146.rc647110710@nixpkgs.nixlore.dev>
In-Reply-To: <126146.rc647084473@nixpkgs.nixlore.dev>
References: <126146@nixpkgs.nixlore.dev> <126146.rc647084473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126146#discussion_r647110710
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -11,15 +11,15 @@
> [...]
>    outputs = [ "out" "lib" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "zchunk";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-MqnHtqOjLl6R5GZ4f2UX1iLoO9FUT2IfZlSN58wW8JA=";
> +    sha256 = "1x7nrrhcafml6sgqr5h73v3hlcyq2275npngik4j6kr7wlj9dsmg";

For all intents and purposes, they are interchangeable.

`hash` parameter allows other hash formats besides SHA256, therefore it is future-proof.
Nonetheless, there is no difference between using `sha256` and `hash` (except some minor annoyances).

On the other hand, some legacy fetchers, like `fetchgit, fetchsvn` &c, weren't updated yet. But they are rarely used, the chance you will come across one of them is small. Just use `hash` and be happy.

About the SRI format, `sha256-<crazy string>=`, it is just a new format for sharing hashes. The new `nixUnstable` tools use it by default.
As far as I remember, this format can be used in any place a hash is required (including fetchers and some special builders).
