From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Mon, 24 Oct 2022 17:24:31 +0000
Message-ID: <188301.c1289354903@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1289354903
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well for one, `filterSource` doesn't actually use path values.
```
filterSource (path: _: trace (typeOf path) false) ./.
```
outputs `trace: string ...`.
I understand the argument for keeping things the same as all the other interfaces, but I also can't see any reason you would ever want your string to be an absolute path as opposed to a path relative to your source. Now, either api can be transformed into the other. You can tack the source directory path onto the relative path, and you can subtract it from the absolute path. That being said, I think tacking it on is easier than removing it, and I also think that no good nix code is ever going to rely on the parts of the path that are outside of the current project. If you want to keep it consistent, I understand, but I think relative paths is definitely the superior API.
