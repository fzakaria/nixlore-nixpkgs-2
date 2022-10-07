From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.buildVimPlugin: hard error if called without pname+version
Date: Fri, 07 Oct 2022 10:29:08 +0000
Message-ID: <194069.c1271415274@nixpkgs.nixlore.dev>
In-Reply-To: <194069@nixpkgs.nixlore.dev>
References: <194069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194069#issuecomment-1271415274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also don't agree with erring when calling without `version` because not all calls to this function are generated.

Yes, this is intended. When you right now don't pass pname+version you get an error with no trace where the error is created.

> Instead of requiring `pname`/`version` as inputs, can we please just use `lib.getName`/`lib.getVersion` as necessary?

This would need to be changed in packdir but for that I would like feedback from @teto which I can't get because he has blocked me which breaks collaboration. 

> This could look something like

The code example is way to complex and complicated for what we are doing here.

> It occurs to me that probably the best solution is to just add a vim test that constructs a plugin with only `name`. This should catch future refactors that reintroduce references to `drv.pname` and avoids unnecessary complexity.

We have that, kinda. https://github.com/NixOS/nixpkgs/pull/193323/files#diff-ef18e443be3c1c6d3542cac9e3c5ed844ef3f3c4a6d16dbd17bd82f9dcc5e5caR76

---


Apparently this was already fixed in #194483 but no on cared to make me aware of that.
