From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Thu, 01 Jul 2021 15:01:03 +0000
Message-ID: <124907.c872319696@nixpkgs.nixlore.dev>
In-Reply-To: <124907@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#issuecomment-872319696
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I can reproduce the same issue, now even with a fresh account, less than 1 week old and less than 1000 messages in total. So this is not an artifact of my account I hope. Again I get the

```
Message search initialization failed

Advanced
Error opening the database: SqlCipherError("Sqlcipher support is missing")
```

Error. So I searched a bit. [This issue](https://github.com/vector-im/element-desktop/issues/657) makes me think that there is a high chance that the SQLCipher error is related to the search not working. So I try to investigate that a bit more. I'm quite sure that the error originates from here: https://github.com/matrix-org/seshat/blob/d43e278d65e656a895cec73ec951f044e0de2c7b/seshat-node/native/src/lib.rs#L157. That functions implementation is over [here](https://github.com/matrix-org/seshat/blob/master/src/database/mod.rs#L107). Now, for SQLCipher support, the following crate is used: https://crates.io/crates/rusqlite . This on then uses https://crates.io/crates/libsqlite3-sys to bind to bind the sqlite C API. So there we are, I believe somehow the ~~sqlite in this build ends up without SQLCipher support~~ SQLCipher is not used/detected by the rusql.

Edit: Oh and this is where the very error string seems to originate from: https://github.com/matrix-org/seshat/blob/7930413986f15225dc7d27848e8b60fea94bb226/src/database/mod.rs#L212 .
