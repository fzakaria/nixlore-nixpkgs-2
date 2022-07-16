From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Sat, 16 Jul 2022 21:31:52 +0000
Message-ID: <181258.c1186297935@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1186297935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is Nginx required if I just want to have `documentserver` and `spellchecker` module?

We would need to port (almost) all of nginx location rules over to Caddy. I currently don't have the time to look into this so for now you would need to use nginx.

> If Nginx is only required for the example server, I would make it optional and disabled by default.

I think the example server is disabled by default and also not fully functional yet but it is also only required for testing purposes and not for the nextcloud integration which is my main target. I am also not even sure if the spellchecker module is working or included in that package.

> Could the postgresql backend created automatically on localhost unless specified otherwise?

That should already happen. I've added a requires and after to make sure onlyoffice is started after postgresql.

> Adding an entry to the release notes would be cool too :)

I don't really want to because fixing bugs will probably be a pain.
