From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 11:27:52 +0000
Message-ID: <121713.c835310059@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835310059
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I have an engineering question about the caching. Maybe you know a best practice.

The worst solution I can think of is having "Map BuildID Build" and on every new downloaded Build I read it from disk via "FromJson" insert the build with "ToJson" that way I write the file 18000 times.

Do I want an sqlite db for this?

The best solution I can think of would be this: Fetch buildids from hydra and read in builds from disk, where they live as on object per line.
Now open the file to write and immediately write back all builds that we had already downloaded and need in this new evaluation. After that start the downloads and append every build as soon as we have it. Since we do this in a withFile context any timeout or exception would probably not lead to loosing builds.
