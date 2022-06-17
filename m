From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 17 Jun 2022 11:44:20 +0000
Message-ID: <176819.c1158790009@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1158790009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfHook only works with shared objects which appear in ldd. Most likely dlopen libraries are not appearing there.

``LD_LIBRARY_PATH`` can be impure if used wrong. In a wrapper of a cli tool that does not exec other things it should be fine though.



> Preferably, I guess it would be the best if we don't install them as dependencies? Since they're optional modules?

We could add option for each of them or just add all by default if they are not to big.
