From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark broken package broken
Date: Sun, 09 Apr 2023 20:20:12 +0000
Message-ID: <225441.c1501205638@nixpkgs.nixlore.dev>
In-Reply-To: <225441@nixpkgs.nixlore.dev>
References: <225441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225441#issuecomment-1501205638
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm skeptical but maybe we can try

```
patches = [
  ...
  (fetchpatch { revert = true; url = "https://github.com/mreineck/pocketfft/commit/764893f3f232d778608025d1256a1c814ce0139e.patch"; hash = ""; })
  (fetchpatch { revert = true; url = "https://github.com/mreineck/pocketfft/commit/5fb931a048d4ed6e2be304bbfb608f655f3da6bf.patch"; hash = ""; })
];
```
