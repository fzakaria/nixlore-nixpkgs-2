From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Thu, 13 May 2021 03:02:01 +0000
Message-ID: <122374.c840254995@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-840254995
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ydlr thanks for the amazing work on this!

Last stretch! I have a couple of tiny comments
- in the installPhase I would like to combine the `shared` stuff into one block
```
  runHook preInstall

 # Some packages like db_connectionn will use _build/shared instead of honoring the $MIX_ENV
 # variable.
for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do   
   if test -d $reldir ; then
      # Some builds produce symlinks (eg: phoenix priv dircetory). They must be followed with -H flag.
      cp  -Hrt "$out/lib/erlang/lib/${name}-${version}" "$reldir"
   fi
done

runHook postInstall
```
If possible, I would like to 
- include the comment about db_connection so that people know why it's been added
- include the example of `phoenix priv directory` so that people know one of the reasons it's been added
- change the [[ condition ]] ; continue to a simpler if statement
- remove the small code block happening with setting $MIX_ENV=shared which does not make sense at all
- we need to add that the lib/erlang/lib path needs to be harmonized with buildRebar3. Just in case people think about changing it in the future.

One more thing unrelated to the installPhase.
We should add a comment in the setupHook to say that mix is using ERL_LIBS to resolve dependencies.
Since it took us quite a while to find out, just to save time to our future selves.


I'm open for discussion or disagreement on any of the points above.

to be sure, feel free to 
- disagree and argument
- say that you have no strong opinion so you would rather have this done in another PR
- or agree

no matter what you choose, I'll help you merge this PR!
Thanks again for the great work on this!
