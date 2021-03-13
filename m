From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Mar 2021 13:31:58 +0000
Message-ID: <112477.c798384376@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-798384376
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the adding `touch config/runtime.exs`.

Here is the problem I ran into
```
warning: both "config/runtime.exs" and "config/releases.exs" have been found, but only "config/runtime.exs" will be used
```

I am actually still using the deprecated releases.exs
(see [ref](https://hexdocs.pm/mix/master/Mix.Tasks.Release.html) )
I had no idea it was deprecated before I read this.
For developpers who haven't made the migration, the behavior is unwanted, since their releases.exs won't be used.
I will make the migration to runtime.exs, however for other people that haven't done it, unless there is a hard deprecation, I don't think we should add a runtime.exs ourselves.
My opinion is that we should leave that to a preBuild overriding.

Let me know of course if you see flaws in my reasoning.
(maybe I'm being too cautious here. The release.exs thing was only made available briefly)

PS: That should be the last issue, let me know if I forgot something.
