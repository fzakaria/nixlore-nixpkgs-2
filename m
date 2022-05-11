From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix sile wrapper issues on darwin.
Date: Wed, 11 May 2022 10:45:14 +0000
Message-ID: <172407.c1123563771@nixpkgs.nixlore.dev>
In-Reply-To: <172407@nixpkgs.nixlore.dev>
References: <172407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172407#issuecomment-1123563771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

1. Diff looks pretty good, though I doubt there aren't any other small fixes for individual packages this affects, that need to be taken care of.
2. Could you please not cc me in the commit message? If that commit would have been merged, every user pushing that commit to their fork will send me an email notification.
3. cc @alerque for the `libtexpdf` issue.
4. This should target branch `staging`, as it triggers too many rebuilds.
5. It'd be nice to see a few examples of packages that build fine with this patch, just to see that it doesn't ruin every package that uses `lua`. Try packages from the `luaPackages` attribute set, such as `luacheck` (it has a CLI interface) and check whether it's wrapper works as expected. It'd be also nice to test packages that plainly use `lua` as a dependency but don't use `luaEnv = lua.withPackages` like `sile` - check whether this patch affects them (it will most likely not, if the `lua` setup-hook works just like before.
