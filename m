From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 16:44:01 +0000
Message-ID: <98299.rc495108855@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.cb764dbc24d5@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.cb764dbc24d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495108855
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12212,7 +12212,7 @@ in
>  
>    dbxml = callPackage ../development/libraries/dbxml { };
>  
> -  dbus = callPackage ../development/libraries/dbus { };
> +  dbus = callPackage ../development/libraries/dbus { systemd = systemdMinimal; };

As noted on an outdated part of the PR (sorry for that),

Instead of depending `systemdMinimal` lets just remove the `dbus` dependency on our toplevel `systemd` package. As it's only used in the test suite (which afaik we disable anyway).    Then we do not need two copies of systemd in our closure.  

(Though we still have to keep it for `udev` I guess; but that's a different issue, not related to this PR)


Source: https://github.com/systemd/systemd/blob/master/meson_options.txt#L338-L339
