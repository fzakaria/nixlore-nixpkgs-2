From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: odoo
Date: Sat, 22 Apr 2023 07:53:13 +0000
Message-ID: <227549.c1518551863@nixpkgs.nixlore.dev>
In-Reply-To: <227549@nixpkgs.nixlore.dev>
References: <227549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227549#issuecomment-1518551863
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 Hello, thanks for taking odoo into NixOS, that is very helpful.  But I don't know how it is expected to be used.  After I enter `http://127.0.0.1:8069/web/database/selector`,  there is a form and two button `Create database`, or `restore a database`, but I cannot tell odoo to use the `odoo` database (which is created by the `services.odoo` module), and if I choose to create a new database, then I'm told `Database creation error: permission denied to create database`.  So it seems I can neither use a existing database nor create a new one.  need some help, thx.

My NixOS Configuration:
```
  services.odoo.enable = true;
  services.odoo.package = pkgs.odoo.overrideAttrs (old: { doCheck = false; });
  services.odoo.settings = {
    options = {
      admin_passwd = "123";
      db_user = "odoo";
    };
  };
  #DOC: https://www.odoo.com/documentation/15.0/administration/install/deploy.html

  nixpkgs.config.permittedInsecurePackages = [
    "qtwebkit-5.212.0-alpha4"
  ];
```
