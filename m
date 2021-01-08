From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.10.0 -> 1.0.3
Date: Fri, 08 Jan 2021 12:41:21 +0000
Message-ID: <108004.c756735877@nixpkgs.nixlore.dev>
In-Reply-To: <108004@nixpkgs.nixlore.dev>
References: <108004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108004#issuecomment-756735877
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar my ten cents:

> * “Add libxkbregistry as configure-time optional library.” Is this included in the package? Can it be built separately?

Well, I think it is a case for multiple outputs.

> * “Add /etc/xkb as extra lookup path for system data files.” Does this load from `/etc` or `${libxkbcommon}/etc`? In the latter case, a patch like https://github.com/NixOS/nixpkgs/blob/9206c0d115c2e13767e7b770b903eda9856f78ee/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch might be necessary to have it working properly.

I think it can be both. The upstream's rationale is this:

>    * Add /etc/xkb as extra lookup path for system data files.
>
>      This completes the usual triplet of configuration locations available for
>      most processes:
>      - vendor-provided data files in /usr/share/X11/xkb
>      - system-specific data files in /etc/xkb
>      - user-specific data files in $XDG_CONFIG_HOME/xkb
>
>      The default lookup order user, system, vendor, just like everything else
>      that uses these conventions.

> * “Add an `xkbcli` command-line utility.” Does the utility work without changes or is some wrapping required?

Wait for the worst. Certainly it will seek configurations in the three paths above.
