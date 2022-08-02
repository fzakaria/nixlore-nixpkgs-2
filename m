From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.protobuf: init at 0.4.0
Date: Tue, 02 Aug 2022 20:13:28 +0000
Message-ID: <184637.c1203169318@nixpkgs.nixlore.dev>
In-Reply-To: <184637@nixpkgs.nixlore.dev>
References: <184637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184637#issuecomment-1203169318
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does the update script accept parameters to only generate expressions for new packages?
> 
> Unlike the vim updater, I dont think it's that smart yet. The way you did is my preferred one. I am bit surprised you didn't need any other dependencies ? other than that ok. Are there some tests you could run ?

Ok, I see.
I had some hickup with running the test-suite because the needed deps aren't in nixpkgs yet and installing via luarocks didn't make them appear in LUA_PATH.
So I added the lua-pkgs to the csv input, ran the expression-gen script and committed them to a tmp-branch to use them as input for a nix-shell.
Worked in my case, but I'm eager to know what would have been a more elegant way to do this? (:

I'll create some extra PRs to bring them in as well.
Anyway, the test-suite passed, as well as running the example code snippet from the [Readme](https://github.com/starwing/lua-protobuf#example).
