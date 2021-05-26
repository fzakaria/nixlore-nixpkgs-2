From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mastodon-init-db.service fails to execute
Date: Wed, 26 May 2021 20:19:11 +0000
Message-ID: <124541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124541
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings.

First, I want to thank everyone for the hard work to bring Mastodon to NixOs.

I am trying to deploy the server on the unstable channel. Here is the log of the failing service:
```
● mastodon-init-db.service
     Loaded: loaded (/nix/store/8cgnyi8rxxk4zm3afxv9c95wrczw3b68-unit-mastodon-init-db.service/mastodon-init-db.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Wed 2021-05-26 22:04:08 CEST; 28ms ago
    Process: 71780 ExecStart=/nix/store/q3i044xxj9295rpb0vriqhwx87h9adr3-unit-script-mastodon-init-db-start/bin/mastodon-init-db-start (code=exited, status=1/FAILURE)
   Main PID: 71780 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 3.799s

maj 26 22:04:08 obikawa14 mastodon-init-db-start[71786]: rails aborted!
maj 26 22:04:08 obikawa14 mastodon-init-db-start[71786]: Psych::SyntaxError: (<unknown>): did not find expected whitespace or line break while scanning a tag at line 22 column 20
maj 26 22:04:08 obikawa14 mastodon-init-db-start[71786]: /nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0/config/environment.rb:5:in `<top (required)>'
maj 26 22:04:08 obikawa14 mastodon-init-db-start[71786]: /nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0/bin/rails:4:in `<main>'
maj 26 22:04:08 obikawa14 mastodon-init-db-start[71786]: Tasks: TOP => db:schema:load => db:load_config => environment
maj 26 22:04:08 obikawa14 mastodon-init-db-start[71786]: (See full trace by running task with --trace)
maj 26 22:04:08 obikawa14 systemd[1]: mastodon-init-db.service: Main process exited, code=exited, status=1/FAILURE
maj 26 22:04:08 obikawa14 systemd[1]: mastodon-init-db.service: Failed with result 'exit-code'.
maj 26 22:04:08 obikawa14 systemd[1]: Failed to start mastodon-init-db.service.
maj 26 22:04:08 obikawa14 systemd[1]: mastodon-init-db.service: Consumed 3.799s CPU time, no IP traffic.
```
And here is my .nix file with the mastodon declaration, mostly a copy of the defaults:
```
{
  pkgs ,
  ...
}: {
  services.mastodon = {
    enable = true;

    automaticMigrations = true;
    configureNginx = true;
    enableUnixSocket = true;
    group = "mastodon";
    localDomain = "mastodon.palin.pl";
    otpSecretFile = "/var/keys/mastodon/otp-secret";
    package = pkgs.mastodon;
    secretKeyBaseFile = "/var/keys/mastodon/secret-key-base";
    sidekiqPort = 55002;
    streamingPort = 55000;
    trustedProxy = "127.0.0.1";
    user = "mastodon";
    vapidPrivateKeyFile = "/var/keys/mastodon/vapid-private-key";
    vapidPublicKeyFile = "/var/keys/mastodon/vapid-public-key";
    webPort = 55001;

    database = {
      createLocally = true;

      host = "/run/postgresql";
      name = "mastodon";
      passwordFile = "/var/keys/mastodon/db-password";
      port = 5432;
      user = "mastodon";
    };

    elasticsearch = {
      host = null;
#      port = 9200;
    };

    extraConfig = {
    };

    redis = {
      createLocally = true;
      host = "127.0.0.1";
      port = 6379;
    };

    smtp = {
      authenticate = true;
      createLocally = false;
      fromAddress = "[---]";
      host = "[---]";
      passwordFile = "/var/keys/mastodon/smtp-password";
      port = 587;
      user = "[---]";
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124541
