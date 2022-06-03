From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: filebeat: missing modules
Date: Fri, 03 Jun 2022 16:44:25 +0000
Message-ID: <168067.c1146167040@nixpkgs.nixlore.dev>
In-Reply-To: <168067@nixpkgs.nixlore.dev>
References: <168067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168067#issuecomment-1146167040
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took me a while but I finally understood what was happening here:

The original project uses a Makefile to build all the beats, with it you must first run `make update` in libbeat, then build the beats, then run `mage update` on each. On the "update" they prepare a python-env and then run other three jobs: `mage fields`, `mage collect`, and `mage config`. With that, a `build/package` directory is created in each beat's directory, and within filebeat's one is the modules directory as we want it.

I'll try opening a PR fixing this at least implementing the mage calls (their Makefile is very impure), otherwise, I think adding this to filebeat7 can do the job too:
```nix
{
    postInstall = ''
      find filebeat/module -name "*.yml" -printf "%P\n" |\
        xargs -I '?' -- install -DT "filebeat/module/?" "$out/bin/module/?"
    '';
}
```
