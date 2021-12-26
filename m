From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Ensure no passwordFile if local db deployment
Date: Sun, 26 Dec 2021 11:39:20 +0000
Message-ID: <148613.c1001161449@nixpkgs.nixlore.dev>
In-Reply-To: <148613@nixpkgs.nixlore.dev>
References: <148613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148613#issuecomment-1001161449
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a type error and tested the functionality with `nixos-shell`, should work now.

This usage of the module works and is legit:
```
services.wordpress = {
  webserver = "caddy";
  sites."blog.project-insanity.org" = {
    database.createLocally = true;
  };
};
```

Whereas these usages are not supported and covered by the assertions:
```
services.wordpress = {
  webserver = "caddy";
  sites."blog.project-insanity.org" = {
    database.createLocally = true;
    user = "something";
  };
};
```
or
```
services.wordpress = {
  webserver = "caddy";
  sites."blog.project-insanity.org" = {
    database.createLocally = true;
    passwordFile = "/tmp/something";
  };
};
```

Ready to merge now :)
