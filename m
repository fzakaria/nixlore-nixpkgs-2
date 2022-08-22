From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Mon, 22 Aug 2022 20:18:40 +0000
Message-ID: <187359.c1222928524@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1222928524
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Keep in mind that I have #179630 laying around, unfinished because I wanted to make the same changes you did here :).

Interesting, I hadnt seen that PR before. I copied some of your code and switched over the remaining update scripts :+1:

I noticed some packages do add `--runtime <RID>` flags themselves with `dotnetFlags` for example, which causes problems in the `fetch-deps` script because of duplicated RID flags. Setting the flag doesnt seem like a bad idea for some packages, for example ArchiSteamFarm attempts to build stuff for the windows target otherwise, which we obviously havent restored for.

Note that we cannot set the flag by default in `buildDotnetModule` to avoid other derivations needing to do so, some packages break with it. Instead I've added some logic to filter out all flags containing RIDs, let me know what you think :)

Also did some unrelated changes to the formatting of the generated `fetch-deps` script, it looks much nicer now which is always great to see.
