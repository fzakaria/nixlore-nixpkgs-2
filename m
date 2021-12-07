From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 07 Dec 2021 16:14:19 +0000
Message-ID: <124556.c988072573@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-988072573
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of feature parity with makeWrapper (to allow substitution), there are a few things which will not work/be the same:
- `--run "..."`-commands which changes directory, or accesses/changes the environment/sources a bash script
- `--argv0 '$0'` -> Commands which take advantage of how the bash runtime will expand expressions like environment variables.

In general, anything which relies on the inner workings of bash/makeWrapper, rather than strictly on the makeWrapper interface will be hard (and possibly not desirable) to port over.
