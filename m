From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Sat, 02 Jan 2021 10:18:12 +0000
Message-ID: <107556.c753455839@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-753455839
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I still have the problem of needing the revision ID and not having an easy way to get that from the version information.

If you don't want to put it manually at each update, you could do
```
(builtins.fetchGit { url = "https://github.com/lightvector/KataGo"; ref = "v1.7.0"; }).rev 
```
