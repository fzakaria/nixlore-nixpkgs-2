From: "scarf005" <scarf005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE SDDM wrongly shows `nixbld` users after installing nix
Date: Sat, 03 Jun 2023 08:36:44 +0000
Message-ID: <235546.c1574786176@nixpkgs.nixlore.dev>
In-Reply-To: <235546@nixpkgs.nixlore.dev>
References: <235546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235546#issuecomment-1574786176
X-GitHub-Login: scarf005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, it would be too taxing for nix installation script to handle all possible login managers. As you mentioned, adding a note that `you may have to modify UID ranges for login managers` for both documentation and install script would be helpful, especially for people not familiar to linux DE.  I'm open to creating a patch for this, but there are a few considerations to be made:

![image](https://github.com/NixOS/nixpkgs/assets/54838975/824b7495-2bf4-4da0-afb1-4e7bd933f327)

Updating documentation would be as easy as adding some more lines at [Note](https://nixos.org/manual/nix/stable/installation/installing-binary.html#multi-user-installation).

However, I'm unsure where exactly to place the notice in the installation script:

https://github.com/NixOS/nix/blob/a15b2c01c0bac226ed34d8ba7e10a563c4a54890/scripts/install-multi-user.sh#L990-L991

1. We could add a new function, `notice_login_manager_uid`, that outputs a message like 
```
Note: Due to nix adding multiple build users, your login manager may change its behavior if it identifies them as real users. Check the configuration of your login manager and set an appropriate UID range if you encounter unexpected behavior.
```
it could be called after `create_build_users`.
2. Alternatively, we could output the message directly from either `create_build_group` or `create_build_users`.
