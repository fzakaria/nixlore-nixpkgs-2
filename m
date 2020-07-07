From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "The Stanley Parable" don't start on Steam
Date: Tue, 07 Jul 2020 23:56:54 +0000
Message-ID: <92572.c655199973@nixpkgs.nixlore.dev>
In-Reply-To: <92572@nixpkgs.nixlore.dev>
References: <92572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92572#issuecomment-655199973
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the game wrapper / launcher like this:

```diff
--- stanley.orig        2020-07-08 00:52:39.788990496 +0100
+++ stanley     2020-07-08 00:52:57.754132002 +0100
@@ -15,7 +15,7 @@
    export DYLD_LIBRARY_PATH="${GAMEROOT}"/bin:$DYLD_LIBRARY_PATH
 elif [ "$UNAME" == "Linux" ]; then
    # prepend our lib path to LD_LIBRARY_PATH
-   export LD_LIBRARY_PATH="${GAMEROOT}"/bin:$LD_LIBRARY_PATH
+   export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:"${GAMEROOT}"/bin
 fi

 if [ -z $GAMEEXE ]; then
```

fixed it for me when trying out the demo though the game spat out few more errors (related to OpenGL drivers) than what's in your output so not sure if that will work for you and I can't say I'm particularly inclined to debug this any further.
