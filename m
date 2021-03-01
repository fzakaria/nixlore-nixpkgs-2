From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 01 Mar 2021 10:57:36 +0000
Message-ID: <112477.c787857289@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-787857289
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very nice find, I hadn't thought about that. What do you mean by breaking the build, though?

After generating the hash the first time, for some reason it tries to generate it again when running the build again. And then it fails because that outputs a different hash. Not sure what's causing it.

> Is the removal of git directories, etc. the reason the lock check fails?

Maybe. I'm not entirely sure what it is checking, some things like remote branches, etc get removed.

> could you point us to it?

I call buildMix like this

```
buildMix {
 ...
 beamDeps = [ git ];
 ...
}
```

but putting it in nativeBuildInputs achieves the same thing

> this effectively ignores the lock check failure, is this correct

yes. it's more of a quick-and-dirty approach, as I didn't had the time to read elixir's code for a real fix.

> Is it the executable bit that weren't set?

most likely. doing chmod a+x should prob work out. 

having the abbility to override postFixup (or set dontWrap=true;) in case the warp is not wanted might possibly be a good idea, in case a more complex setup has binaries that the wrap does not apply to
