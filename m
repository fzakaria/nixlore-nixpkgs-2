From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Mon, 28 Mar 2022 19:42:14 +0000
Message-ID: <165781.c1081064645@nixpkgs.nixlore.dev>
In-Reply-To: <165781@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#issuecomment-1081064645
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I think "[ cc-by-nc-40 ]" would be correct?

`[ cc-by-nc-40 ] ++ lib.optional isServer gpl2Plus` [I suppose](https://github.com/varnholt/dynablaster_revenge/blob/75538ac3f1080fbdf91c58b533e487ceb6eb2aec/server/src/servermain.cpp#L5-L8)?

> When I switch from "--run" to "--chdir" as you suggested, then nix-build fails:
> "Builder called die: makeWrapper doesn't understand the arg --chdir"

The commit that adds `--chdir` hasn't reached master yet. It causes lots of rebuilds, so it goes via [staging](https://nixos.org/manual/nixpkgs/stable/#idm140737315148848) which will take awhile. You can track the progress [here](https://nixpk.gs/pr-tracker.html?pr=164746).

You can use `--chdir` now by changing the PR target to staging (and [rebasing your branch](https://github.com/NixOS/nixpkgs/pull/157996#pullrequestreview-872242634) to avoid mass-pings), but it might make reviewing harder. And I think that PR has missed this month's staging-next iteration, so it'll take awhile to land in master… I suppose `--run` is fine, as long as it gets updated to `--chdir` once that wrapper function is available.
