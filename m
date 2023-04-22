From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ouch_0.3.1_=E2=86=92_0.4.1_(backport_from_u?= =?utf-8?q?nstable)?=
Date: Sat, 22 Apr 2023 23:23:29 +0000
Message-ID: <227555.c1518895144@nixpkgs.nixlore.dev>
In-Reply-To: <227555@nixpkgs.nixlore.dev>
References: <227555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227555#issuecomment-1518895144
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ouch 0.4.1 uses feature from rust 1.65, which isn't available in Nixpkgs/NixOS 22.11. Compiling ouch 0.4.1 fails with this error:
```rust
 error[E0658]: `let...else` statements are unstable
    --> src/extension.rs:147:5
     |
 147 | /     let Some(mut name) = path.file_name().and_then(<[u8] as ByteSlice>::from_os_str) else {
 148 | |         return (path, extensions);
 149 | |     };
     | |______^
     |
     = note: see issue #87335 <https://github.com/rust-lang/rust/issues/87335> for more information
```
NixOS 23.05 will release in a little over a month, which will get ouch 0.4.1, hopefully that would help. You can track the schedule in https://github.com/NixOS/nixpkgs/issues/223562
