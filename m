From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mattermost: split and build webapp from source
Date: Sat, 12 Jun 2021 16:05:23 +0000
Message-ID: <126629.c860073520@nixpkgs.nixlore.dev>
In-Reply-To: <126629@nixpkgs.nixlore.dev>
References: <126629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126629#issuecomment-860073520
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a little bit more context.
It appears the version is from feb 18 https://github.com/mattermost/mattermost-server/releases?after=v5.31.3
They recently upgraded from node 12 to node 16 https://github.com/mattermost/mattermost-webapp/commits/master/package-lock.json

The build failure is most likely a dependency problem. (yarn2nix not translating the dependencies just like they are in the package-lock.json). Unfortunately I tried to use node2nix to generate the dependencies. It seems to work fine, up until I try to build it, then I get a segfault (from nix). Maybe it's just on my system.

Here are things that can be tried.
- try node2nix on your system. (you have to run `node2nix --development -l package-lock.json` to generate the files. Then create a derivation for the dependencies just like in the readme. Very similar to what you are doing with yarn2nix). If it segfaults on your system, then it's really a bug in nix.
- Update the mattermost version first then try again? Like I was saying, there has been heavy changes on the js side since that release. You might get a better chance with the dependencies. I tried on the latest master to install dependencies and build with npm and didn't run in any problems. So if the yarn2nix fails it's a dependency problem.
- Go the Fixed Output Derivation way. We have to remember to actually use node 12. It might not be the prettiest way, but in my experience it will work every time.


You can try disabling the source-map, but if there really is an error in the dependencies generated then you have no idea what you will get after building.
