From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Wed, 20 Jul 2022 23:53:05 +0000
Message-ID: <181258.c1190883067@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1190883067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh this is though ... Nginx will now run Onlyoffice on http://office.example.org:8080. Now I'm using Caddy as a reverse proxy for the domain [office.example.org](https://office.example.org). Unfortunately Nginx will always redirect to http and port 8080. Not sure how to fix this :(

I would recommend to only use nginx as a reverse proxy. Probably some of the Headers I set for the proxy are not set from caddy. Those headers are very important for onlyoffice and strange bugs will occur if they are missing.

The url to AllFonts is supposed to be ``https://onlyoffice.example.org/7.1.1-23/sdkjs/common/AllFonts.js``.

Also I would recommend to clear ``/var/lib/onlyoffice``. It can contain stale caches from debugging which can break things.
