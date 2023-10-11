From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Wed, 11 Oct 2023 02:25:45 +0000
Message-ID: <260299.c1756639131@nixpkgs.nixlore.dev>
In-Reply-To: <260299@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#issuecomment-1756639131
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me see if I understand your point. You're claiming the non-`symlinkJoined` attrs are useful because one could do:
```nix
mkShell {
    buildInputs = [ rocmPackages.meta.foobar ];
}
```

And that would just work.

But why wouldn't this:
```nix
mkShell {
    buildInputs = [ rocmPackages.meta.foobar-joined ];
}
```

Yield the same result/experience for the end-user?
