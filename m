From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /config/users-groups: moving from `users...hashedPassword` to `passwordFile` breaks `/etc/shadow`
Date: Mon, 22 Feb 2021 19:22:51 +0000
Message-ID: <99433.c783613066@nixpkgs.nixlore.dev>
In-Reply-To: <99433@nixpkgs.nixlore.dev>
References: <99433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99433#issuecomment-783613066
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I probably just ran into a similar issue that is probably caused by the same bug as this issue.
I first switched to passwordFile from hashedPassword, but the format of the password in passwordFile was wrong. And so the /etc/shadow entry for my user became empty, which makes sense.
But then when the I fixed the format of the passwordFile and rebuillt, the shadow entry contained my actual password(not hashed). 
I used the same solution as you, deleted the entry and rebuilt.
