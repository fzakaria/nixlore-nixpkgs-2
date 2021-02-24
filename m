From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Wed, 24 Feb 2021 14:40:21 +0000
Message-ID: <113958.c785122070@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-785122070
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx configuration should be updated to match https://docs.nextcloud.com/server/21/admin_manual/installation/nginx.html. In particular, I don't see the following rules in Nextcloud module.

```nginx
    location = / {
        if ( $http_user_agent ~ ^DavClnt ) {
            return 302 /remote.php/webdav/$is_args$args;
        }
    }
```

Microsoft clients aren't handled by Nextcloud module.

```nginx
    location ^~ /.well-known {
        # The following 6 rules are borrowed from `.htaccess`

        location = /.well-known/carddav     { return 301 /remote.php/dav/; }
        location = /.well-known/caldav      { return 301 /remote.php/dav/; }
        # Anything else is dynamically handled by Nextcloud
        location ^~ /.well-known            { return 301 /index.php$uri; }

        try_files $uri $uri/ =404;
    }
```

There is no dynamic handling rule.

As for index check, it's done by nextcloud-cron, so message only disappearing after some time is normal, it's not an issue with NixOS.

As for `default_phone_region`, there isn't a good default setting, however I think the module should have an option (`services.nextcloud.config.defaultPhoneRegion` maybe) to specify it if an user wants to disable a warning. NixOS shouldn't provide a default here, but I also don't think it should require a value to be provided, the default behavior (requiring `+` prefix for phone numbers) is not wrong.
