From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Mon, 15 Mar 2021 21:24:05 +0000
Message-ID: <109798.c799762205@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-799762205
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so running `nix-shell -p glew` helps. Mindustry starts again after that. That means that somehow it (glew) is not properly picked up as a dependency. Why is a big question to me. Reopened since we now at least have a pointer to why this is going wrong.

I've found this out / got the log by using `strace -f <java> <mindustry-jar> 2>&1 | grep openat`.
