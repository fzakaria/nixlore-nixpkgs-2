From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Sat, 30 Sep 2023 14:16:02 +0000
Message-ID: <258202.c1741775972@nixpkgs.nixlore.dev>
In-Reply-To: <258202@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#issuecomment-1741775972
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdarocha does this look reasonable? I think it does require some work though. The binary makes calls to external utilities that are not in the path of `func` at the moment. One of which is `gozip` that is a go module embedded in the repository. Also I wasn't sure how the previous dependencies were deduced. They were only used in `LD_LIBRARY_PATH` as far as I could tell, but checking with `ldd` there aren't any unresolved dependencies even without the dependencies.

I'm planning on still working on this when I have the time, but as you told in the previous PR you could help with this I wanted to present the current state of things.
