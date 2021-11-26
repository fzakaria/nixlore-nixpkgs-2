From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: provide default value for python3Env
Date: Fri, 26 Nov 2021 12:03:33 +0000
Message-ID: <147241.rc757448040@nixpkgs.nixlore.dev>
In-Reply-To: <147241.patch.547b472fdf30@nixpkgs.nixlore.dev>
References: <147241@nixpkgs.nixlore.dev> <147241.patch.547b472fdf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147241#discussion_r757448040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -17,7 +17,7 @@ let
>      , wrapperArgs ? []
>      , manifestRc ? null
>      , withPython2 ? false
> -    , withPython3 ? true,  python3Env ? null

I think the right fix here would be to error if python3Env is null. Overriding inputs to null is an anti pattern.
