From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snipe-it package not working in NixOS 22.11
Date: Mon, 19 Dec 2022 14:42:10 +0000
Message-ID: <205791.c1357772053@nixpkgs.nixlore.dev>
In-Reply-To: <205791@nixpkgs.nixlore.dev>
References: <205791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205791#issuecomment-1357772053
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, I am back again.

Unfortunately, I couldn't reproduce the reported behaviour with the latest `release-22.11` branch. I tried the following to reproduce the behaviour:
- Install NixOS 22.05
  ```console
  [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
   - system: `"x86_64-linux"`
   - host os: `Linux 6.0.11, NixOS, 22.05 (Quokka), 22.05pre-git`
   - multi-user?: `yes`
   - sandbox: `yes`
   - version: `nix-env (Nix) 2.8.1`
   - nixpkgs: `/etc/src/nixpkgs`
  ```
- Configure Snipe-IT with the following config:
  ```nix
  { ... }:

  {
    services.snipe-it = {
      enable = true;
      appKeyFile = /path/to/dummy-secret;
      hostName = "debugsnipeit.example.invalid";
      database.createLocally = true;
      mail = {
        # ...
      };
      nginx = {
        enableACME = true;
        forceSSL = true;
      };
    };

    networking.firewall.allowedTCPPorts = [ 80 443 ];
  }
  ```
- Visit debugsnipeit.example.invalid, run the setup wizard, creating an admin user
  ![2022-12-19T15:25:32+01:00](https://user-images.githubusercontent.com/73759599/208448247-10ee8a18-269c-406f-ab2b-30cc07898149.png)
- Upgrade to NixOS 22.11 and reboot
  ```console
  [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
   - system: `"x86_64-linux"`
   - host os: `Linux 6.1.0, NixOS, 22.11 (Raccoon), 22.11pre-git`
   - multi-user?: `yes`
   - sandbox: `yes`
   - version: `nix-env (Nix) 2.11.1`
   - nixpkgs: `/etc/src/nixpkgs`
  ```
  ![2022-12-19T15:07:35+01:00](https://user-images.githubusercontent.com/73759599/208448470-28a3f788-3c16-44f6-b573-34e063a266bd.png)
