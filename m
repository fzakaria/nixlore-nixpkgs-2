From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prosody lacks ACME integration, requiring manual reload to avoid expired certificates
Date: Sat, 14 Aug 2021 11:44:38 +0000
Message-ID: <133904.c898883711@nixpkgs.nixlore.dev>
In-Reply-To: <133904@nixpkgs.nixlore.dev>
References: <133904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133904#issuecomment-898883711
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also explicitly adding the dependency to the systemd service, as you currently do.

I'm personally not in favor of having prosody triggering the ACME certificate generation. I prefer having an explicit let's encrypt configuration. In my experience, this kind of NixOS magic often backfires.

However, I have no objections about adding a `managedByACME` or `acmeCert` boolean option to `sslOpts`, set to true when the host (or the vhost) ssl cert is supposed to be managed by the let's encrypt module. We'd then fold over the vhosts and introduce the ACME systemd target dependency when needed.
