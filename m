From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Tue, 10 Oct 2023 19:28:37 +0000
Message-ID: <260255.c1756095166@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1756095166
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260255` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- garage_0_9 (garage_0_9_0)

-----

Result of `nixpkgs-review pr 260255` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- garage_0_9 (garage_0_9_0)

-----

Both Darwin systems are failing on 0.9 with a bunch of integer type mismatches.
```
error[E0308]: mismatched types
   --> src/rpc/system.rs:902:40
    |
902 |                 let avail = x.blocks_available() * x.fragment_size() as u64;
    |                                                    ^^^^^^^^^^^^^^^^^^^^^^^^ expected `u32`, found `u64`

error[E0277]: cannot multiply `u32` by `u64`
   --> src/rpc/system.rs:902:38
    |
902 |                 let avail = x.blocks_available() * x.fragment_size() as u64;
    |                                                  ^ no implementation for `u32 * u64`
    |
    = help: the trait `Mul<u64>` is not implemented for `u32`
    = help: the following other types implement trait `Mul<Rhs>`:
              <u32 as Mul>
              <u32 as Mul<ByteSize>>
              <u32 as Mul<std::time::Duration>>
              <u32 as Mul<&u32>>
              <&'a u32 as Mul<u32>>
              <&u32 as Mul<&u32>>

error[E0308]: mismatched types
   --> src/rpc/system.rs:903:30
    |
903 |                 let total = x.blocks() * x.fragment_size() as u64;
    |                                          ^^^^^^^^^^^^^^^^^^^^^^^^ expected `u32`, found `u64`

error[E0277]: cannot multiply `u32` by `u64`
   --> src/rpc/system.rs:903:28
    |
903 |                 let total = x.blocks() * x.fragment_size() as u64;
    |                                        ^ no implementation for `u32 * u64`
    |
    = help: the trait `Mul<u64>` is not implemented for `u32`
    = help: the following other types implement trait `Mul<Rhs>`:
              <u32 as Mul>
              <u32 as Mul<ByteSize>>
              <u32 as Mul<std::time::Duration>>
              <u32 as Mul<&u32>>
              <&'a u32 as Mul<u32>>
              <&u32 as Mul<&u32>>

error[E0308]: mismatched types
   --> src/rpc/system.rs:909:26
    |
909 |         self.meta_disk_avail = mount_avail(meta_dir).map(|(_, a, t)| (a, t));
    |         --------------------   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `Option<(u64, u64)>`, found `Option<(u32, u32)>`
    |         |
    |         expected due to the type of this binding
    |
    = note: expected enum `std::option::Option<(u64, u64)>`
               found enum `std::option::Option<(u32, u32)>`

error[E0308]: mismatched types
   --> src/rpc/system.rs:911:32
    |
911 |             DataDirEnum::Single(dir) => mount_avail(dir).map(|(_, a, t)| (a, t)),
    |                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `Option<(u64, u64)>`, found `Option<(u32, u32)>`
    |
    = note: expected enum `std::option::Option<(u64, u64)>`
               found enum `std::option::Option<(u32, u32)>`
```
