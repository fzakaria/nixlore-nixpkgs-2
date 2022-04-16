From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add support for caddy webserver
Date: Sat, 16 Apr 2022 10:03:48 +0000
Message-ID: <164565.c1100626908@nixpkgs.nixlore.dev>
In-Reply-To: <164565@nixpkgs.nixlore.dev>
References: <164565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164565#issuecomment-1100626908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but I'll remain opposed to the proposed change:

* maintaining HTTP routing for several webservers shifts an additional maintenance workload towards the Nextcloud maintainers that I'm not willing to take. Yes, we also support e.g. multiple database systems here, but in contrast to what the HTTP server is supposed to do it's a rather trivial thing IMHO (to be clear, it's already non-trivial on certain occasions to keep the nginx config working for several majors, so this is not about laziness from my side).
* there's some documentation in the manual on how to configure nextcloud with an alternative reverse proxy using httpd as example. This is also supposed to work with caddy instead.
* speaking of httpd, httpd and nginx are the most popular reverse-proxies/webservers out there and we already decided against directly implementing httpd support into the module, so I don't see any reason why we should make an exception now for an even less popular one (even though I acknowledge that there are fair reasons for caddy to be used).
* Finally, if we want to make our services modules independent of a reverse proxy (which is needed in case of e.g. php/phpfpm applications), we should do it as suggested in https://github.com/NixOS/nixpkgs/issues/22067 by implementing a "global" solution rather than blowing up every single module.

Hence I'm closing, from my PoV that's all to say about it. If there are some reasons you feel that haven't been addressed here, feel free to leave a comment anyways!
