From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: support cross-compilation
Date: Thu, 12 May 2022 17:07:07 +0000
Message-ID: <172280.c1125230218@nixpkgs.nixlore.dev>
In-Reply-To: <172280@nixpkgs.nixlore.dev>
References: <172280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172280#issuecomment-1125230218
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looking at the derivation, we're explicitly packaging examples and tests:

```
    mv bin/{test,examples}/* $bin/bin/
```

That's a very curious choice. I wonder what motivated this in the first place, I can't really think of a reason why this would be useful... but maybe I'm just lacking imagination :) Need to dig up history at some point...

I don't particularly like it, but given that the rest of the derivation makes this assumption that "examples and tests go together", I'm OK with your current approach. I suspect this derivation needs a lot of love and care, but we don't need to address all issues now, and I don't believe this makes anything worse.
