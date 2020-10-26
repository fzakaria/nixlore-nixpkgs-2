From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 26 Oct 2020 13:06:31 +0000
Message-ID: <100655.c716533326@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-716533326
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another new error, therefore more progress! :-)

> bwrap: Can't bind mount /oldroot/ on /newroot/: No such device

I think this is probably pressure-vessel's bwrap getting confused by being run inside another bwrap. It uses `pivot_root()`, which has confusing and poorly-documented requirements.
