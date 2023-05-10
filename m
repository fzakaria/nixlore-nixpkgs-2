From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onagre
Date: Wed, 10 May 2023 22:31:51 +0000
Message-ID: <230604.c1542892071@nixpkgs.nixlore.dev>
In-Reply-To: <230604@nixpkgs.nixlore.dev>
References: <230604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230604#issuecomment-1542892071
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The panic message:
```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Io(Custom { kind: Other, error: "could not acquire lock on \"/home/jmfv/.local/share/onagre/db\": Os { code: 11, kind: WouldBlock, message: \"Resource temporarily unavailable\" }" })', src/db/mod.rs:29:37
```

It shows there is an error at:
`/home/jmfv/.local/share/onagre/db`, the error is: `Os { code: 11, kind: WouldBlock, message: \"Resource temporarily unavailable\" }" }`

The line in the project is: 
```
src/db/mod.rs:29:37
```

The corresponding line in `onagre` is:
https://github.com/oknozor/onagre/blob/8d4ffe9f7f38cb2d1eb3023a128856c209100cf1/src/db/mod.rs#L29

It shows this:
```
        Database {
            inner: sled::open(path).unwrap(),
        }
```

Sled is a library for a mostly in memory database. The unwrap here makes the application crash, because `sled::open(path)` returns an error.
I'm not sure what the error is, but maybe you can alleviate it with:

```
rm /home/jmfv/.local/share/onagre/db
```
This will delete the database.
