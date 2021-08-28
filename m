From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Sat, 28 Aug 2021 12:04:21 +0000
Message-ID: <113343.c907617182@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-907617182
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there least some sort of one-shot systemd job that we could create that users would run by hand instead of the above? How are e.g. postgresql migrations handled today?

You can definitely run fs-repo-migrations in a dependency or PreStart command.

> AFAIK, on postgresql migrations are always handled by applications themselves.

Are you referring to Postgres version migrations or application schema migrations? Applications migrating their own schema is definitely the common case but I have yet to see an application that will automatically migrate your postgres from 9.2 to 9.3. The IPFS case is somewhat in the middle because it is both the application and the database. But in this case I think it makes sense to act like the application and run the migrations on startup.
