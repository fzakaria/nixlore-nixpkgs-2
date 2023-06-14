From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Wed, 14 Jun 2023 13:31:46 +0000
Message-ID: <234122.rc1229628065@nixpkgs.nixlore.dev>
In-Reply-To: <234122.rc1229584906@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev> <234122.rc1229584906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#discussion_r1229628065
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -34,6 +34,9 @@ mkDerivation rec {
>      })
>    ];
>  
> +  # HACK `propagatedSandboxProfile` does not appear to actually propagate the sandbox profile from `qt5.qtbase`
> +  sandboxProfile = qtbase.__sandboxProfile;

That makes sense. It makes it even more clear this is a workaround since the `__propagatedSandboxProfile` should be applied automatically.
