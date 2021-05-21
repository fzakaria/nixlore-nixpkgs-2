From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge: 1.8.1 -> 1.9.0
Date: Fri, 21 May 2021 23:19:35 +0000
Message-ID: <123937.rc637294638@nixpkgs.nixlore.dev>
In-Reply-To: <123937.rc637294617@nixpkgs.nixlore.dev>
References: <123937@nixpkgs.nixlore.dev> <123937.rc637294617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123937#discussion_r637294638
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -1,45 +1,50 @@
> [...]
> -    cd ..
> +    export HOME=$(mktemp -d)
> +    export SURGE_DISABLE_NETWORK_TESTS=TRUE
>      build/surge-headless
>    '';
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

```
["trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938"]
```
