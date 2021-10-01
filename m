From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add missing option enable
Date: Fri, 01 Oct 2021 13:08:05 +0000
Message-ID: <140060.c932212142@nixpkgs.nixlore.dev>
In-Reply-To: <140060@nixpkgs.nixlore.dev>
References: <140060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140060#issuecomment-932212142
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not good, the message doesn't get triggered with my current config.
```
error: The option `services.dokuwiki.REDACTED-HOSTNAME.hostName' does not exist. Definition values:
       - In `<unknown-file>': "REDACTED-HOSTNAME"
```
With this conf:
```
    dokuwiki = {
      "REDACTED-HOSTNAME" = {
        enable = true;
        hostName = "REDACTED-HOSTNAME";
        # Permissions cheat sheet
        #
        # 0: no permission
        # 1: read
        # 2: edit
        # 3: create
        # 4: upload
        # 5: delete
        # 6: admin
        #
        # Special groups:
        # @ALL: unregistered users
        # @users: registered users
        acl = ''
          * @ALL 0
          * @users 4
          * @admin 6
          wiki:* @ALL 1
          wiki:* @admin 6
          public:* @ALL 1
          public:* @users 4
          public:* @admin 6
        '';
        usersFile = "/var/lib/dokuwiki/users";
        extraConfig = ''
          $conf['title'] = "REDACTED Wiki";
          $conf['hidepages'] = '^:(public*)';
          $conf['disableactions'] = 'register';
        '';
        # Let's generate that with our own webroot.
        nginx = {
         addSSL = true;
         sslCertificate = "/var/lib/acme/REDACTED-HOSTNAME/fullchain.pem";
         sslCertificateKey = "/var/lib/acme/REDACTED-HOSTNAME/key.pem";
         locations = {
           "/.well-known/acme-challenge" = {
             root = "/var/www/REDACTED-HOSTNAME/";
           };
          };
        };
      };
    };
```
-----------

After removing `hostname`, I get:
```
error: The option `services.dokuwiki.REDACTED-HOSTNAME.nginx' does not exist. Definition values:
       - In `<unknown-file>':
```
I feel like this error is getting triggered **before** the warnings section gets evaluated.
