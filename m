From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer{,-bin}: 2022.1228.0 -> 2023.207.0
Date: Thu, 16 Feb 2023 11:41:24 +0000
Message-ID: <216575.c1432956465@nixpkgs.nixlore.dev>
In-Reply-To: <216575@nixpkgs.nixlore.dev>
References: <216575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216575#issuecomment-1432956465
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delan The reason this happens is because what triggers OfBorg to build a derivation in a PR is the name of the commits. So if you have 2 commits, one named `osu-lazer: 2022.1228.0 -> 2023.207.0` and another one named `osu-lazer-bin: 2022.1228.0 -> 2023.207.0`, OfBorg will parse the commit messages and triggers a build for both `osu-lazer` and `osu-lazer-bin`. 

This does not work if you name the commit as `osu-lazer{,-bin}: 2022.1228.0 -> 2023.207.0`, because OfBorg does not understand glob (maybe it should!).

Of course, in this case you can always trigger OfBorg manually and this works too. For example (quoting @ just to not trigger it):

`@`ofborg build osu-lazer osu-lazer-bin
