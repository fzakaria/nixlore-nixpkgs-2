From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrokey-app2: init at 2.1.2
Date: Wed, 13 Sep 2023 16:13:32 +0000
Message-ID: <254924.c1717931843@nixpkgs.nixlore.dev>
In-Reply-To: <254924@nixpkgs.nixlore.dev>
References: <254924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254924#issuecomment-1717931843
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still waiting on any kind of action (that is, review or merge) on my PR but as I still use my Nitrokey 3 and intend to do so for the foreseeable future I'm still committed to keep the package (and PR as long as it takes) up to date.

I'm not sure why you'd need `pynitrokey` to be packaged differently (after all, my PR works fine with the way it's currently packaged), but if we really need to package it both as application and as package, the best way imho would be to change the current build to use `buildPythonPackage` (and of course move the file etc.) and then use `pynitrokey = with pythonPackages; toPythonApplication pynitrokey;` in `all-packages.nix` to build the application. That way we wouldn't have to repeat the entire derivation.
