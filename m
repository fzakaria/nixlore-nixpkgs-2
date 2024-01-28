From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: openFirewall option
Date: Sun, 28 Jan 2024 17:56:11 +0000
Message-ID: <245202.c1913674673@nixpkgs.nixlore.dev>
In-Reply-To: <245202@nixpkgs.nixlore.dev>
References: <245202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245202#issuecomment-1913674673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is paperless a special case? Because if not, I think we should leave it up to end users whether they want to access the service via a reverse proxy or not (and have a convenient openFirewall option to go along with it).

No, most services that are just plain HTTP do not have an openFirewall option because they don't need one. Also if we take a look at the upstream information available, they recommend using nginx as a reverse proxy to add TLS https://github.com/paperless-ngx/paperless-ngx/wiki/Using-a-Reverse-Proxy-with-Paperless-ngx and I couldn't find an option to do TLS in paperless itself.

In addition to that paperless is a service with very sensible and personal data and sending that unencrypted over the wire is irresponsible and dangerous. I think while it is important to give people freedom, we should prevent them from doing obviously irresponsible things and exposing their most sensitive data over plain text is one of it.

Since even without this option, people can easily achieve their goal, I am not convinced that we should do this change.
