From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: add tests
Date: Sun, 14 Aug 2022 03:43:19 +0000
Message-ID: <185173.rc945224123@nixpkgs.nixlore.dev>
In-Reply-To: <185173.patch.301f549df961@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev> <185173.patch.301f549df961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173#discussion_r945224123
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -73,6 +73,26 @@ stdenv.mkDerivation rec {
>      libxkbcommon
>    ];
>  
> +  cmakeFlags = ["-DBUILD_TESTS=yes"];
> +
> +  doCheck = true;
> +  checkPhase = ''

How about:

```
checkPhase = ''
  set -e
  ./xmpp-vala-test
  ./signal-protocol-vala-test
'';
```

That'd be less code.
