From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 07 Oct 2022 09:58:47 +0000
Message-ID: <192285.c1271386081@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1271386081
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @illdefined A small design question: do you think an easy-mode option for reverse-proxying should be added (e.g. using nginx) with some sensible defaults if enabled and the ability to customize the resulting vhost? A lot of modules seem to contain it (e.g. bookstack, dolibarr, fluidd, matomo, nextcloud -- though the latter does only seem to support nginx from what I remember, and I had to hack it to make it work with Caddy)
> 
> I personally don’t like it that much because of the high variability of deployment environments. While the test and the config guide rely on nginx, my own playground uses HAProxy, which may be more difficult to configure but better suited to my needs.
> 
> I’ll give it some more thought.

I played around a bit with various ideas to set up the database automatically. `postgresql.ensureDatabases` etc. don’t exactly fit our needs and I wouldn’t want to to touch `postgresql.initialScript` from a module, in addition to difficulties handling the secrets. I considered adding another systemd service to set up the database, as this would allow proper treatment of secrets, but making it idempotent is not trivial as PostgreSQL does not support anything like `CREATE (ROLE|DATABASE) IF NOT EXISTS`. It would require copying some of the hacks/workarounds from the PostgreSQL module. And such a database setup service would only work locally or require the user to configure extra credentials with the `CREATEDB` capability.

Implementing that feels a bit like feature creep, but as Akkoma only supports PostgreSQL and won’t work without proper database initialisation, it might be worth the effort and extra code.

Any thoughts on that?
