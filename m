From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sat, 09 Oct 2021 21:03:26 +0000
Message-ID: <112046.c939361290@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-939361290
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've found this one [here](https://github.com/sigprof/nur-packages/blob/1df14af8abfe29a983e6832651547cc4112b4e39/pkgs/vdhcoapp/default.nix)

nice!

thing is, that one was made with npm2nix which generates [these huuuuge lockfiles](https://github.com/sigprof/nur-packages/blob/1df14af8abfe29a983e6832651547cc4112b4e39/pkgs/vdhcoapp/node-packages.nix),
which should be replaced with package-lock.json, stored in the upstream repo (vdhcoapp), to keep nixpkgs small

the 5KB patch can be compressed to
`sed -i -E s|(require)|if (process.execPath.endsWith("/node") process.execPath = process.argv[1];\n\1|' index.js`
not tested, but im feeling lucky ; )
