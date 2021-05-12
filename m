From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Wed, 12 May 2021 12:51:34 +0000
Message-ID: <122287.c839746327@nixpkgs.nixlore.dev>
In-Reply-To: <122287@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#issuecomment-839746327
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could do all the migrations in a single step. Post-deployment migrations are a zero-downtime measure. If you are okay with temporary errors or some downtime during upgrade, you don’t need it.

Such steps will?
...
3. Restart all Mastodon processes
4. Clear cache:
  - Non-Docker: ...
  - Docker: ...
  - NixOS: `sudo su - mastodon -s /bin/sh -c "mastodon-env tootctl cache clear"`
5. Now that the new code is running, we can finish the database migrations. This will run the post-deployment ones:
  - Non-Docker: ...
  - Docker: ...
  - NixOS: `sudo su - mastodon -s /bin/sh -c "mastodon-env rails db:migrate"`
6. Restart all Mastodon processes
