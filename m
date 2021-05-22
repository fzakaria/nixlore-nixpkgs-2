From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Sat, 22 May 2021 10:05:50 +0000
Message-ID: <123561.c846385863@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-846385863
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But for the meantime, how about a `prepareForTests` hook that reads a list `keepDirsForCheckPhase` and deletes all directories from the current directory which are not listed?
> By default this list would include `./test ./tests`.

I thought it would probably be easier to do that if we first got rid of `setup.py` invoked tests. `setup.py` often reads arbitrary other files which would make it more complicated to find and list them.
I have issued a PR here to deprecate `setuptoolsCheckHook`: https://github.com/NixOS/nixpkgs/pull/124002
