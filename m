From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nginx config
Date: Mon, 17 Aug 2020 00:56:41 +0000
Message-ID: <95508.c674604862@nixpkgs.nixlore.dev>
In-Reply-To: <95508@nixpkgs.nixlore.dev>
References: <95508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95508#issuecomment-674604862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand though why the CSS file lands in the datadirectory and not in the (writable) /store-apps-prefix where the app itself is installed as well.

Maybe it's being generated during install, rendered from `store-apps/maps/css/Leaflet.LinearMeasurement.scss and auto-generated stuff lands in the appdata directory? It also has this weird name that looks like they want to prevent caching. Not sure where it comes from.

I've scrolled through the source code of both nextcloud/server and nextcloud/maps but I'm not sure where any of this is happening.
