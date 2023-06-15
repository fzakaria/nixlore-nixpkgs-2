From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 15 Jun 2023 10:58:10 +0000
Message-ID: <236295.c1592827915@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1592827915
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You definitely shouldn't need to do this to use peer authentication.

Holy, you're right! I just removed all the hacks I had in my config, and only added `database.uri` set to `postgres:///lemmy?host=/run/postgresql&user=lemmy` and it works.

What I'd take a look at is why it doesn't work when the database.uri is not defined, shouldn't it default to the same thing when using `database.createLocally = true`?
