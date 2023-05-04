From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 04 May 2023 03:42:23 +0000
Message-ID: <226671.c1534054222@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1534054222
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a little more progress. Looks like #225748 also changed `appimage-run`. I was originally thinking it was an issue with the changes done to the davinci derivation but it was actually the change to `appimage-run` that is causing davinci to no longer build.

If you modify the `appimage-run` derivation to use `buildFHSEnvChroot` instead of  `buildFHSEnv` davinci builds.

I'm guessing that's not something likely to change though.. so I might have to come up with a different solution. 

@Atemu Im pretty unfamiliar with the changes made to `buildFHSEnv` so if you have any suggestions I would greatly appreciate it 😄

I can override it as seen in the PR below but I'm just not sure if that is a valid solution.
