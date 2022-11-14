From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Mon, 14 Nov 2022 01:14:17 +0000
Message-ID: <163482.c1312919000@nixpkgs.nixlore.dev>
In-Reply-To: <163482@nixpkgs.nixlore.dev>
References: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482#issuecomment-1312919000
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I am still hitting this...
Though, I am using the homemanager module to set the qt theme/style:
```
qt = {
  enable = true;
  platformTheme = "gnome";
  style = {
    name = "adwaita-dark";
    package = pkgs.adwaita-qt;
  };
};
```
Combined with starting keepassxc via `XDG_DATA_DIRS= keepassxc` and opening a file chooser results in crashing.
The created keepassxc wrapper does not add gsettings-schemas paths to `$XDG_DATA_DIRS`.
Is the wrapping broken or am I missing something here?
