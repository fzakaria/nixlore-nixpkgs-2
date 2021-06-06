From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 07:47:43 +0000
Message-ID: <125885.c855355351@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855355351
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL `nix why-depends`
I was browsing randomly through the doc and discovered this.
Needless to say it works!
```
❯ nix why-depends ./result ../../nixpkgs#erlang
/nix/store/l0339q9yqnqya6al8ay0b3bmg9m3rmvv-union-0.0.1
└───lib/bcrypt_elixir-2.3.0/priv/bcrypt_nif.so.dSYM/Contents/Resources/DWARF/bcrypt_nif.so: ….............
    → /nix/store/k5vq393x6c0ykfwamwcy0jhlf6iw9d8w-erlang-24.0.2
```

Looking at the reference inside the file, it's just a reference to erts, so I think the erlang path can just be replaced with the $out path in this case. However the location of the file is so deeply nested, I'm not so sure how to get to it. Perhaps just grep for the erlang path inside the postFixHook and replace that with the $out path? I'm not yet fixed on this solution, suggestions are welcome.


I also made a small mistake in the substituteInPlace syntax, fixing this.
