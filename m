From: "maratbn" <maratbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logic for configuring the WordPress service appears to be missing password-propagation to MySQL
Date: Wed, 02 Jun 2021 02:21:12 +0000
Message-ID: <125318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125318
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The logic for configuring the WordPress service appears to be missing the functionality to properly configure the new MySQL database for the WordPress instance when the option 'services.wordpress...database.createLocally' is configured as 'true'.

Specifically, the logic to configure the new MySQL database that the WordPress instance needs to be able to access seems to be missing the functionality to propagate its database password (specified via the option 'services.wordpress...database.passwordFile').

This results in the WordPress error screen "Error establishing a database connection" when visiting the WordPress instance with a web browser, as the MySQL service will reject the WordPress instance's attempt to access its database with the configured password.

The logic that propagates just the MySQL database user when 'createLocally' is 'true' is here -- https://github.com/NixOS/nixpkgs/blob/724ed08df02546fea2ab38613d615dd47461528c/nixos/modules/services/web-apps/wordpress.nix#L284

But there does not seem to be corresponding logic for the password.

 
### Steps to reproduce

(1) Specify the following configuration for 'services.wordpress' in 'nixos/configuration.nix':

  ...
  ...
  services.wordpress."mysite.mymachine" = {
    database = {
      host = "127.0.0.1";
      name = "wordpress";
      passwordFile = pkgs.writeText "wordpress-insecure-dbpass" "mypassword";
      createLocally = true;
    };
    virtualHost = {
      adminAddr = "admin@mymachine";
      serverAliases = [ "mysite.mymachine" ];
    };
  };
  ...
  ...

(2) Run command 'nixos-rebuild switch'.
(3) Open web browser and visit http://mysite.mymachine

   The screen "Error establishing a database connection" will appear.

(4) Start mysql console as root user with 'mysql'.
(5) Enter command 'show databases;'.  List of databases will appear.
(6) Enter command 'use mysql;'.  This will switch to the database MySQL uses to keep track of allowed "users" and their passwords.
(7) Enter command 'select User, Password from user;'.  Observe that the 'wordpress' "user" does not have a password.  (This configures MySQL to allow access to the Unix user 'wordpress' without a password; however, the 'httpd' instances started to run the WordPress site are running under a different Unix user 'wwwrun'.)


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.4064.1b688ca59ba (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4064.1b688ca59ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125318
