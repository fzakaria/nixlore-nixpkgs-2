From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitlab: Improve support for GitLab Pages
Date: Thu, 16 Mar 2023 11:31:01 +0000
Message-ID: <135926.c1471783402@nixpkgs.nixlore.dev>
In-Reply-To: <135926@nixpkgs.nixlore.dev>
References: <135926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135926#issuecomment-1471783402
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me like this breaks evaluation of system configurations where gitlab is used without enabling pages- I just tried to udpate my machine using nixos-unstable and got an error "error: The option `services.gitlab.pages.settings.pages-domain' is used but not defined."

I'm not that experienced in nix, but to me it looks like the pages domain is used here even if pages is disabled and that's the cause: https://github.com/NixOS/nixpkgs/blob/ac718d02867a84b42522a0ece52d841188208f2c/nixos/modules/services/misc/gitlab.nix#L162

I don't have time to write a proper bug report right now, but my gitlab configuration is this:
gitlab configuration
```nix
services.gitlab = {
    enable = true;
    databasePasswordFile = "/var/keys/gitlab/db_password";
    initialRootPasswordFile = "/var/keys/gitlab/root_password";
    https = true;
    host = "example.com";
    port = 443;
    user = "gitlab";
    group = "gitlab";
    smtp = {
      enable = true;
      address = "localhost";
      port = 25;
    };
    secrets = {
      dbFile = "/var/keys/gitlab/db";
      secretFile = "/var/keys/gitlab/secret";
      otpFile = "/var/keys/gitlab/otp";
      jwsFile = "/var/keys/gitlab/jws";
    };
    extraConfig = {
      gitlab_shell = {
        ssh_port = 1234;
      };
    };
  };
```
