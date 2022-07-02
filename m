From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install all training data for libpostal fix #38024
Date: Sat, 02 Jul 2022 22:23:55 +0000
Message-ID: <179613.r1026791806@nixpkgs.nixlore.dev>
In-Reply-To: <179613@nixpkgs.nixlore.dev>
References: <179613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179613#pullrequestreview-1026791806
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My concern with this is the closure size. Before:
```
$ nix path-info -Sh /nix/store/jyma264p10d48xgvmf2w59548c09sz92-libpostal-1.1
/nix/store/jyma264p10d48xgvmf2w59548c09sz92-libpostal-1.1	 39.8M
```
After:
```
$ nix path-info -Sh /nix/store/hrpg0gb5wpdn8z85rnkkdvz9ihvccy5q-libpostal-1.1
/nix/store/hrpg0gb5wpdn8z85rnkkdvz9ihvccy5q-libpostal-1.1	  1.9G
```

I originally packaged libpostal as a dependency of osmscout-server. Osmscout-server downloads the libpostal data it requires at runtime, so the absence of the data has never been an issue for that particular use case. Naturally we want to make it easy for people to use libpostal for other stuff too, but ideally not at a cost to existing users. Given that:
1. Osmscout-server is (originally at least) designed to run on mobile devices, where disk space is not quite as plentiful as elsewhere.
2. Osmscout-server reduces disk space by only downloading a subset of the data (e.g. with just map data for my local area, Osmscout-server has downloaded 475M of postal data onto my device)
3. I'm not sure whether Osmscout-server will take advantage of the nix-installed libpostal data even if it's present, so we're potentially looking at 1.9G of redundant data _in addition to_ the data downloaded by Osmscout-server.

I think 1.9G is just too big to install as part of the package unless its really needed for all use cases.

I would suggest making the data part optional, either:
1. Create a separate libpostal-data package which can optionally be installed alongside libpostal, or
2. Add a flag to the libpostal derivation called something like `withData`, so users/other derivations can decide whether they want the bundled data or not.
