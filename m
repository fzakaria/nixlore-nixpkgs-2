From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Mon, 07 Mar 2022 22:05:29 +0000
Message-ID: <161570.c1061184794@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1061184794
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well consider the "env hooks" setup hooks do. What should those be run against? Also consider splicing, which does still happen in the `build == host != target` native case (`buildPackages` what bootstrapping). There is also sorts of subtle stuff.

I think I would either prefer

 - Full explicit. we had a `checkBuildInputs` and `checkNativeBuildInputs`, or maybe `deps{Build,Host,Target}{Build,Host,Target}Check`.

- Go back to `checkInputs` is just `buildInputs`, and extend the `PATH` and whatnot before the testing phase. (Maybe also run all the setup hooks again?!)
