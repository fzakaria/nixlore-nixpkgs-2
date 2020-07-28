From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Tue, 28 Jul 2020 14:10:53 +0000
Message-ID: <93946.c665063600@nixpkgs.nixlore.dev>
In-Reply-To: <93946@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#issuecomment-665063600
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if it's the same problem everyone in that thread was having, but this comment mentions ac_rtld error: !part->elf, which I believe is caused by the cache collision:

Ok, yeah it seems like multiple things got mixed up in that issue.

I've gone ahead and pushed the important fix into staging 535a3e8d48e1a390bb7097fc7995f2d628855d40 and rebased your branch.

Regarding the rest of the commits:
- ff4481bada95e75f2f9fbdfcc3e605c0f560bd05: I'll try to double check / test this to avoid regressions but it LGTM (@corngood thanks for your great work btw!)
- 48d248e345261cd46b42530945f8235327d9a5d5: I haven't yet checked if this works with patchelf 0.11 (#91145). Other than that I don't see any problems with it but I think someone else should review it (maybe @lovek323 @7c6f434c @dtzWill?).
