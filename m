From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Tue, 28 Jul 2020 17:08:29 +0000
Message-ID: <93946.c665162671@nixpkgs.nixlore.dev>
In-Reply-To: <93946@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#issuecomment-665162671
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well I guess the concern was patchelf 0.11 being using on libLLVM?

Yes, exactly.

> I did build llvm 9 and 10, and the notes are intact. I also stepped through the uuid code to verify it gets used.

Awesome, thanks :)

@vcunat do you have an opinion / any comments regarding ff4481bada95e75f2f9fbdfcc3e605c0f560bd05? I think it's the way to go but I cannot really estimate the potential regressions. The main drivers should all be fine but as @corngood noted [here](https://github.com/NixOS/nixpkgs/pull/93946#discussion_r460851558) not everything is using a build-id yet. If we encounter regressions we could then fix them properly (mesa shouldn't rely on any timestamps for reproducible builds and they seem to agree) but it might be difficult for users to track these regressions down (which is my main concern as I know how annoying graphics bugs can unfortunately be). But I don't have any objections if anyone would like to merge this right away, I just don't want to make that decision alone with my limited knowledge. (And I guess Mesa updates regularly come with some regressions/bugs anyway, so I might be just overthinking this.)
