From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: khal won't build on master because of failing tests
Date: Tue, 24 Jan 2023 18:13:53 +0000
Message-ID: <205014.c1402380175@nixpkgs.nixlore.dev>
In-Reply-To: <205014@nixpkgs.nixlore.dev>
References: <205014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205014#issuecomment-1402380175
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can, using `overridePythonAttrs`

```nix
  khal = super.khal.overridePythonAttrs (_: {
    doCheck = false;
  });
  todoman = super.todoman.overridePythonAttrs (_: {
    doCheck = false;
  });
```

note: I had to add the same overlay for `todoman`, since it also has problems with tests.

Both problems seem to be caused by an update to `icalendar` package
