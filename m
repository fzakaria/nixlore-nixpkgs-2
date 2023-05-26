From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server crashes on startup
Date: Fri, 26 May 2023 11:22:47 +0000
Message-ID: <232822.c1564243667@nixpkgs.nixlore.dev>
In-Reply-To: <232822@nixpkgs.nixlore.dev>
References: <232822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232822#issuecomment-1564243667
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It's just helpful to see the _exact_ derivation you're running and then the less precise but also useful jdtls version (1.21.0).

Did you search the upstream project at all? https://github.com/eclipse/eclipse.jdt.ls/issues/2194 seems to be the same (cryptic) error and the issue there was not including the `-data /path/to/my/workspace` option. It doesn't seem like you've done this when running the project manually from the command line.  Your config snippet (`cmd = { os.getenv("JDTLS"), '-data'}`) does not include a value for the `-data` option either.

[`eclipse.jdt.ls`](https://github.com/eclipse/eclipse.jdt.ls) has this to say about it:

> Choose a value for -data: An absolute path to your data directory. eclipse.jdt.ls stores workspace specific information in it. This should be unique per workspace/project.

I personally use  `$XDG_CACHE_HOME/jdtls/$PWD`, which ends up being something like $XDG_CACHE_HOME/jdtls/home/matt/projects/xyz` so each project is isolated.
