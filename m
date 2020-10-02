From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: df location
Date: Fri, 02 Oct 2020 17:56:00 +0000
Message-ID: <99387.c702874618@nixpkgs.nixlore.dev>
In-Reply-To: <99387@nixpkgs.nixlore.dev>
References: <99387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99387#issuecomment-702874618
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding, this is an issue with the applications that depend on df having a specific path, and either need to be compiled with the appropriate flags (if path flexibility is provided in that manner) or patched to, for example, search for binaries from the PATH environment variable.

For erlang, you probably want to search for how that library function implements calling df, and then figure out how something with a nonstandard FHS should interface with it/how it should interface with a nonstandard FHS. ideally it already uses the standard PATH method and you just need to make sure df is in scope. (I'm guessing this it not the case, because I think the current-system directory is usually in PATH)
