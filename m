From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: fix generated pkg-config file
Date: Sun, 05 Jul 2020 19:23:45 +0000
Message-ID: <92307.rc449910075@nixpkgs.nixlore.dev>
In-Reply-To: <92307.patch.5b37e8cf1a96@nixpkgs.nixlore.dev>
References: <92307@nixpkgs.nixlore.dev> <92307.patch.5b37e8cf1a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92307#discussion_r449910075
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -30,8 +30,14 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake python ];

```suggestion
  nativeBuildInputs = [ cmake python validatePkgConfig ];
```
It'd be nice to make use of the pkg-config validation hook from https://github.com/NixOS/nixpkgs/pull/87866
