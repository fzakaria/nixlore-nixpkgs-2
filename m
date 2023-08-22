From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.2.5 -> 0.3.1
Date: Tue, 22 Aug 2023 15:26:32 +0000
Message-ID: <250565.c1688427247@nixpkgs.nixlore.dev>
In-Reply-To: <250565@nixpkgs.nixlore.dev>
References: <250565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250565#issuecomment-1688427247
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might wanna replace the proxy Cargo.toml with the gatherer cargo.toml

Also, that behaviour is intended.
```rust
    let args = std::env::args().collect::<Vec<_>>();
    if args.len() < 3 {
        std::process::exit(ExitCode::MissingProgramArgument as i32);
    }
```
Yes, an error message should've been printed too, but that's upstream's problem.

EDIT: Added MR upstream https://gitlab.com/mission-center-devs/mission-center/-/merge_requests/43
