From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji has started taking forever to build.
Date: Sat, 09 Apr 2022 19:41:14 +0000
Message-ID: <167869.c1094113540@nixpkgs.nixlore.dev>
In-Reply-To: <167869@nixpkgs.nixlore.dev>
References: <167869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167869#issuecomment-1094113540
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a better bisection and got 69da642a5a9bb433138ba1b13c8d56fb5bb6ec05 (https://github.com/NixOS/nixpkgs/pull/163439) which is much more helpful.  I saw that PR but thought it seemed too old. I guess I forgot how long a staging cycle can take.

cc @evils @jtojnar @erictapen 

I don't know what the best approach here is. Report the bug upstream to fontforge or openmoji? There are a lot of warnings and errors in the build so I suspect that it may be an openmoji problem and fontforge was doing its best before and working but now is failing?

The command I used for reference was:

```
git bisect run zsh -c 'set -x; nix build -f . openmoji-color --max-silent-time 600 |& tee /tmp/out; [[ $pipestatus[1] == 0 ]] && exit 0; grep -- "-openmoji-.*timed out after .* seconds of silence" /tmp/out && exit 1; exit 125'
```
