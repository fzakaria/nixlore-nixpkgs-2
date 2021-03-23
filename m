From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fresh install - Error: Command "upgrade" is not defined.
Date: Tue, 23 Mar 2021 21:43:56 +0000
Message-ID: <111175.c805286170@nixpkgs.nixlore.dev>
In-Reply-To: <111175@nixpkgs.nixlore.dev>
References: <111175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111175#issuecomment-805286170
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this too:

I'd misconfigured the postgres database (the nextcloud module doesn't setup a nextcloud user and role on the db, which I'm used to for other modules), so the `nextcloud-setup` service errored out with a database "role doesn't exist" issue. Once I fixed this, I hit this problem, which went away with a good old `rm -rf /var/lib/nextcloud`.
