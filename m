From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 22:46:51 +0000
Message-ID: <172583.c1124360925@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124360925
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case the function only returns one error. Also we can't rely on unsetting PATH because the commands might be absolute paths.

I think inside the build environment it would be very difficult for any program to have access to absolute PATHs, at least on NixOS, thanks to the sandbox. Could be an issue in non-NixOS Linux/Darwin though. Of course, the program can still link directly on the package itself, but them I don't see that much issue (at least in most cases). For the few problematic cases out there we could have a option to disable the check or something.
