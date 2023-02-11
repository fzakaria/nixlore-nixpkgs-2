From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Sat, 11 Feb 2023 23:33:44 +0000
Message-ID: <199731.c1426898849@nixpkgs.nixlore.dev>
In-Reply-To: <199731@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#issuecomment-1426898849
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get rid of IFD, one would need to filter out `Identity` and `Pinning` with `jq` and then somehow rewrite `systemd.services.ipfs.preStart` to do the merge instead of using `lib.recursiveUpdate` for that. Do you think you can get rid of IFD here? I can probably do the first part but I'm not sure about the second part. I know that IFD is strongly discouraged in Nixpkgs but this seemed like the best way at the time. Did you notice any of the disadvantages of IFD or did you say it is "unfortunate" just because it is to be avoided out of principle?

I hadn't thought about the use-case of changing the `Datastore` to use `badgerds`. What would be the best way to make this easier? Maybe by somehow allowing to set `profile` to `badgerds`? Any other suggestions?
