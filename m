From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Sat, 12 Mar 2022 21:41:10 +0000
Message-ID: <161570.c1065969214@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1065969214
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also consider splicing, which does still happen in the build == host != target native case 

I had not thought of that. However adding checkInputs to both native and non native still looks correct to me in this case, unless you need target libs for checks, which would be weird as you can't run target executables during checks. And even if it really happens this is probably very rare, whereas we are talking about fixing every ocamlPackage and everything using cppunit and similar things.

> Go back to checkInputs is just buildInputs, and extend the PATH and whatnot before the testing phase. (Maybe also run all the setup hooks again?!)

That would be very impractical. Notably, `foo.overrideAttrs (_: { doCheck = false; })` would not remove checkInputs from the build closure anymore.

> Full explicit. we had a checkBuildInputs and checkNativeBuildInputs, or maybe deps{Build,Host,Target}{Build,Host,Target}Check.

Why not. That would require a treewide change from checkInputs to checkNativeBuildInputs to keep current packages working.
