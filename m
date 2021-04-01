From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onboard: No status icon in GNOME3
Date: Thu, 01 Apr 2021 10:34:05 +0000
Message-ID: <117942.c811817324@nixpkgs.nixlore.dev>
In-Reply-To: <117942@nixpkgs.nixlore.dev>
References: <117942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117942#issuecomment-811817324
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rhoriguchi . enabling this extension does not help, and i do not have it on Ubuntu, but the icon is shown.

On Ubuntu it is installed an enabled by default.

---

> I have realised this issue is not specific to Onboard: VLC is also missing status icon under NixOS.

Works fine on unstable:

![image](https://user-images.githubusercontent.com/6047658/113281150-7bf8c880-92e5-11eb-9887-13984a14743d.png)

Relevant config (this is with home-manager but same can be achived with `services.desktopManager.gnome3.extraGSettingsOverrides`):
```nix
users.users.USERNAME.packages = [ pkgs.gnomeExtensions.appindicator ];

home-manager.users.USERNAME.dconf = {
  enable = true;

  settings."org/gnome/shell".enabled-extensions = [ pkgs.gnomeExtensions.appindicator.uuid ];
};
'';
