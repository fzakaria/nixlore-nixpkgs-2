From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskellPackages.servant: stop building documentation
Date: Wed, 30 Dec 2020 13:25:32 +0000
Message-ID: <107858.c752595830@nixpkgs.nixlore.dev>
In-Reply-To: <107858@nixpkgs.nixlore.dev>
References: <107858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107858#issuecomment-752595830
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think @maralorn tried something like that for some other derivations in haskellPackages, but he ended up removing it. Maybe it was annoying to always keep updated?

I did stuff like that and it worked. The point is, that I have never done it as a permanent solution only as a temporary reminder as a "fix this once we can". I think putting asserts into the code to break eval on update is a great way to enforce timely action on an issue. But in reality this just means we write it on @peti s todo-list. I assume bumping this hash is around five minutes of work evry time. So this would only be worth it if people actually use this documentation. Do you still @Profpatsch? Because I am pretty sure I wouldn‘t even know about it and just look at it online.

An alternative would be to insert something in the doCheck phase that asserts the documentation and package versions match. That would be the cleaner approach. But it would break servant regularly. While noticing and fixing that would be slower, in theory it could have the benefit on not relying alone no petis intervention.
