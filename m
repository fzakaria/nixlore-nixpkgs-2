From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Mon, 12 Jun 2023 17:10:27 +0000
Message-ID: <234122.rc1226982742@nixpkgs.nixlore.dev>
In-Reply-To: <234122.patch.d014e56db450@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev> <234122.patch.d014e56db450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#discussion_r1226982742
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -34,6 +34,8 @@ mkDerivation rec {
>      })
>    ];
>  
> +  sandboxProfile = qtbase.__sandboxProfile;

In `qtkeychain` you added a comment explaining why we can't use `propagatedSandboxProfile`, might be in order here too?

Maybe we should open an issue on the sandbox profile not being propagated?
