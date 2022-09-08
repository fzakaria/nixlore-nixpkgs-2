From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 08 Sep 2022 21:05:21 +0000
Message-ID: <187359.c1241232559@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1241232559
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we throw when generating `fetch-deps` if it encounters a platform that we dont recognize, ive set the default platform to the one from the dotnet SDK. Removed occurances of `platforms.all` so everything still works fine.

Also fixed our usage of `mktemp` in `fetch-deps`, all our temporary files/directories now have a proper name and we dont hardcode `/tmp` anymore.
