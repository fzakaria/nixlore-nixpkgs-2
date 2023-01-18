From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Wed, 18 Jan 2023 06:20:47 +0000
Message-ID: <181787.c1386549157@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1386549157
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to get this building on my arm mac, I had to update the platforms on several of these packages, and now bumping into this error building fbthrift

```
error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
```

I see you tried to address this with this line: https://github.com/NixOS/nixpkgs/pull/181787/files#diff-2b78e1719b2b799aa459d40ebb853e1eca68a96078d25eb4be51bac9c895e152R23

Seems a bit off that 10.13 was working for you, given the error explicitly says 10.14.
