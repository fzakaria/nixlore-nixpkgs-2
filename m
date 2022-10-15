From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vsmtp: init at 1.3.3
Date: Sat, 15 Oct 2022 02:04:19 +0000
Message-ID: <182552.c1279631691@nixpkgs.nixlore.dev>
In-Reply-To: <182552@nixpkgs.nixlore.dev>
References: <182552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182552#issuecomment-1279631691
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this on darwin intel:
```
error[E0308]: mismatched types
    --> src/vsmtp/vsmtp-common/src/libc_abstraction.rs:80:52
     |
80   |     match unsafe { libc::initgroups(user.as_ptr(), gid) } {
     |                    ----------------                ^^^ expected `i32`, found `u32`
     |                    |
     |                    arguments to this function are incorrect
```
I couldn't find information whether it's supposed to work on macs.
