From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Mar 2021 15:26:41 +0000
Message-ID: <112477.rc590469140@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590469140
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -29,6 +38,8 @@ stdenvNoCC.mkDerivation ({
>  
>    installPhase = ''
>      mix deps.get --only ${mixEnv}
> +    find $TEMPDIR/deps -type d -name ".git" -print0 | xargs -0 -I {} rm -rf "{}"

I think I have fallen into the same issue as @mkg20001, it seems that with this, Mix simply doesn't compile code from a git repo. In my case, I've seen errors from `absinthe_phoenix` and `icalendar`, both of which [are pulled from GitHub](https://framagit.org/framasoft/mobilizon/-/blob/1.0.7/mix.exs), and both errors seems to indicate that the code doesn't exist (respectively a missing `use`, and a missing `defstruct`).

Removing this line allows the whole project to compile.

I'll have to do some more tinkering to see what works and what doesn't.
