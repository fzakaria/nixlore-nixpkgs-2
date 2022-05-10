From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 10 May 2022 06:36:40 +0000
Message-ID: <140898.r967241354@nixpkgs.nixlore.dev>
In-Reply-To: <140898@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#pullrequestreview-967241354
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool work, thanks :+1: . I haven't yet had time to test if this works on my machines yet. Nevertheless, I was wondering if you have tried to use variables in the keys of `locations`.

Something like:
```nix
locations = {
          "= ${webRootOrSlash}" = {
            priority = 100;
            extraConfig = ''
              if ( $http_user_agent ~ ^DavClnt ) {
                return 302 /remote.php/webdav/$is_args$args;
              }
            '';
          };
 };
```

This notation would make reviewing this PR easier as less lines will have changed. Also, could you introduce a variable `webRootOrSlash` wich captures the small if expression you repeat?

Finally, If I would set webroot to "/nextcloud" could I still use /other for other things? I'm not sure another nginx configuration can be used that would server there, If this is not possible, that should be noted in the documentation.
