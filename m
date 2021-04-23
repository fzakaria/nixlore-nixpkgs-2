From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix clangd wrapper
Date: Fri, 23 Apr 2021 16:32:25 +0000
Message-ID: <120229.c825775680@nixpkgs.nixlore.dev>
In-Reply-To: <120229@nixpkgs.nixlore.dev>
References: <120229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120229#issuecomment-825775680
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the thing is, what we are trying to paper over in the wrapper is really a `clangd` bug -- it has full command lines in its `compile_commands.json` and should really just do the `-v /dev/null -o /dev/null` thing itself, per each compiler driver it encounters. I don't know whether complicating the wrapper any further to get a little closer is worth it.

Clang has tones of logic to detect include directories on various platforms/architectures, that's why they don't bother with it. 
I don't think this will change any time soon.
