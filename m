From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cantata: dynamic playlists broken due to removal of perl from default system packages
Date: Tue, 08 Sep 2020 14:29:18 +0000
Message-ID: <97402.c688915592@nixpkgs.nixlore.dev>
In-Reply-To: <97402@nixpkgs.nixlore.dev>
References: <97402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97402#issuecomment-688915592
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have the time to give it go, I think this should do the trick:

```nix
postPatch = ''
  patchShebangs playlists
'';
```

And then add `perl` to `buildInputs`.
