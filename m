From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Thu, 27 Jan 2022 00:40:49 +0000
Message-ID: <156822.rc793164818@nixpkgs.nixlore.dev>
In-Reply-To: <156822.patch.2a6a3d2c4762@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev> <156822.patch.2a6a3d2c4762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#discussion_r793164818
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -38,6 +35,12 @@ static char *wrapper_debug = "WRAPPER_DEBUG";
>  #define LE32_TO_H(x) (x)
>  #endif
>  
> +static noreturn void assert_failure(const char *assertion) {

May be a bit nit-picky, but would it be possible to split out this new `assert_failure` stuff from the "require argc > 0" stuff into separate commits? When skimming the diff, it wasn't immediately obvious to me where this new requirement was encoded... A separate commit that just adds the `ASSERT(argc >= 1);` line would be an improvement, IMHO.
