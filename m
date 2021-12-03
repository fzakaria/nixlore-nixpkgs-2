From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: provide default value for python3Env
Date: Fri, 03 Dec 2021 18:56:30 +0000
Message-ID: <147241.rc762173216@nixpkgs.nixlore.dev>
In-Reply-To: <147241.rc757448040@nixpkgs.nixlore.dev>
References: <147241@nixpkgs.nixlore.dev> <147241.rc757448040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147241#discussion_r762173216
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

> But it's an optional feature, isn't it?

Yes but since nix is lazily evaluted it is never actually build when behind lib.optional(s)/ if then else.
