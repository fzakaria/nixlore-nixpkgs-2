From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add http listener for uwsgi
Date: Thu, 15 Apr 2021 09:43:30 +0000
Message-ID: <119503.c820286669@nixpkgs.nixlore.dev>
In-Reply-To: <119503@nixpkgs.nixlore.dev>
References: <119503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119503#issuecomment-820286669
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the config suggested in the module docs both Mailman core and
> Hyperkitty are running, but Mailman core can not connect to Hyperkitty,
> since the default hyperkitty.baseUrl is not set up by the module.
>
> This adds an http proxy for the default baseUrl
> http://localhost/archiver/, so the default config can have working mail

Typo in your commit message here.  Should say "/archives/".

> archiving.

Would it make more sense to set this up in uwsgi directly, rather than
nginx, so we're not going through two layers of HTTP servers?

In my configuration (which doesn't use services.mailman.service yet), I
do it like this:

    services.mailman.hyperkitty.baseUrl = "http://localhost:18507/lists/hyperkitty";
    services.uwsgi.instance = {
      http = "localhost:18507";
      # ...
    };
