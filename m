From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: fix tiny build
Date: Fri, 15 Sep 2023 10:08:42 +0000
Message-ID: <254895.rc1327088086@nixpkgs.nixlore.dev>
In-Reply-To: <254895.rc1326987000@nixpkgs.nixlore.dev>
References: <254895@nixpkgs.nixlore.dev> <254895.rc1326987000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254895#discussion_r1327088086
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
> @@ -32,7 +32,7 @@ in stdenv.mkDerivation rec {
>      (lib.enableFeature enableTiny "tiny")
>    ];
>  
> -  postInstall = ''
> +  postInstall = if enableTiny then null else ''

Yeah, that's true.

There's a convention for `lib.optionals` in CONTRIBUTING.md saying that `if cond then [ ... ] else null` should always be converted to `lib.optionals`, I'd like this to apply to the other `lib.optional*` but the rule isn't there anyway.
