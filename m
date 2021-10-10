From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: preload sqlcipher library from nixpkgs
Date: Sun, 10 Oct 2021 20:36:01 +0000
Message-ID: <131843.c939548627@nixpkgs.nixlore.dev>
In-Reply-To: <131843@nixpkgs.nixlore.dev>
References: <131843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131843#issuecomment-939548627
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva thanks for the ping and sorry about my delayed reply. I'm really upset about the way upstream handles this and was hoping that a proper upstream fix would be merged (IIRC https://github.com/signalapp/better-sqlite3/pull/3 should fix it upstream). Anyway, I like the current approach and using `better_sqlite3.node` was a horrible hack in the first place (which I don't like either). It's just a bit annoying that we cannot easily ensure/guarantee that `signal-sqlcipher` doesn't diverge from `signalapp/better-sqlite3` in a meaningful way, which is my main concern (but at least it should be fine as long as the major SQLite version matches and the VM test should help a bit as well).

I'll probably merge this within the next 7 days but I haven't completely made up my mind yet (usually things are much simpler to decide but in this case I'm still traumatized by the past issues due to stupid decisions by Signal-Desktop...).
