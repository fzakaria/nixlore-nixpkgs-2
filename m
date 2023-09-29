From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-updater-utility: 2.31.0 -> 2.37.0
Date: Fri, 29 Sep 2023 04:35:41 +0000
Message-ID: <253899.r1650039579@nixpkgs.nixlore.dev>
In-Reply-To: <253899@nixpkgs.nixlore.dev>
References: <253899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253899#pullrequestreview-1650039579
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't see anything in the code that should be changed, and it does seem to run for me if I set `--path`:

```
✦ ❯ pocket_updater --path testing_pocket_stuff/
path: testing_pocket_stuff/
Analogue Pocket Core Updater v2.31.0
Checking for updates...
A new version is available. Downloading now...
Download complete.                                                                                                                                          
testing_pocket_stuff/pocket_updater.zip
Go to https://github.com/mattpannella/pocket-updater-utility/releases/tag/2.36.2 for a change log
Update downloaded. Would you like to [c]ontinue with the current version, or [q]uit? [c/q]: ⏎      
```

One thing to note is that it needs `--path` set else you run into a situation like this:

```
❯ pocket_updater
Analogue Pocket Core Updater v2.31.0
Checking for updates...
A new version is available. Downloading now...
Well, something went wrong. Sorry about that.
Read-only file system : '/nix/store/j6sim6qd2q47wmnb9rsmbmndk99bjjnq-pocket-updater-utility-2.31.0/lib/pocket-updater-utility/pocket_updater.zip'
```

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
