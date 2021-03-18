From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow vim_configurable to disable X11
Date: Thu, 18 Mar 2021 08:55:50 +0000
Message-ID: <116716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116716
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `vim_configurable` package hard-codes various X11 libraries as dependencies while making many other features optional, including GUIs. It would be nice to have an option to disable the X11 feature and the related `buildInputs`.

The use case I have in mind is installing a custom Vim on a remote server. Pulling X libraries, even without enabling a GUI, adds a few dozen megabytes for something essentially useless.

An approach is doing something like this:
```nix
vim_configurable.override {
  libX11 = null; libXext = null; libSM = null; libXpm = null;
  libXt = null; libXaw = null; libXau = null; libXmu = null; libICE = null;
  config.vim.gui = "none";
}
```
but it doesn't feel very clean...

Any thoughts from @lovek323 or @equirosa ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116716
