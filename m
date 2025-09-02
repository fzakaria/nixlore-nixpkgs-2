From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Tue, 02 Sep 2025 11:49:43 +0000
Message-ID: <213320.rc2315841220@nixpkgs.nixlore.dev>
In-Reply-To: <213320.rc2246615369@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.rc2246615369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2315841220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -30,6 +30,7 @@ let
>        luabitop
>        luadbi-sqlite3
>        luaunbound
> +      luaossl

I totally missed this 😅 

> master is still at 0.12.5 so we still require this :/

It should be on 13.0.2 now.



> To clarify your poitn about withExtraLuaPackages, you suggest that if any muc's offline_delivery option is set then the nixos module overrides cfg.packages default value to a pkgs.prosody.override with extra lua packages/community modules?
> 
> That'd mean the package isn't cached, but prosody isn't too bad so I guess it's fine; I'm just more used to seeing packages provide all the features required by what the nixos module might need and have the module toggle these by config. (that and I'm not sure how to override the default package actually, if you say it's possible I'll look at other modules if I can find an example)

Yep, then it wouldn't be cached but that is quite easy to do as I imagine most people load at least one community module.
We can probably add an apply to the package option or add a package variable which does that. Something like:

```
package = cfg.package.override { .... };
```
And then we use package everywhere.
