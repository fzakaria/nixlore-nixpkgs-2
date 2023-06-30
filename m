From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations #2
Date: Fri, 30 Jun 2023 12:33:54 +0000
Message-ID: <240715.c1614588820@nixpkgs.nixlore.dev>
In-Reply-To: <240715@nixpkgs.nixlore.dev>
References: <240715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240715#issuecomment-1614588820
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @hacker1024 @gilice @SuperSandro2000 

---

> Please add lndir to nativeBuildInputs

Done

---

> Can you try to reduce the nested let ins here? Having more variables in a higher scope would be probably preferable.

Done. I reduced most of the let ins.

---

> Can we move this out of the `?`? otherwise changing one value here requires copying all of this.

I'm not sure where to move the default value to.
And like @hacker1024 said:
> I don't think it's such a big deal. Someone who chooses to configure this will probably not need half of these defaults anyway and simply choose exactly what they need without complex conditionals.

you would usually edit `supportsLinuxDesktop` or `supportsAndroid`. If you need more control over the artifacts, you edit `includedEngineArtifacts`
