From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Fri, 17 Mar 2023 10:37:59 +0000
Message-ID: <221413.c1473635098@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1473635098
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think that long-term we should find a way to pass the correct crt-static and linker for both host and target (in cargo terms), when the target-applies-to-host feature in cargo is stabilized etc.
I agree with Alyssa that unforseen breakages like with RUSTFLAGS and also other problems like mentioned [here](https://github.com/NixOS/nixpkgs/pull/198311#issuecomment-1326894295) are not good, and thus the solution implemented by this PR is currently the best option we have for making musl dynamically linked and statically linked work while not breaking too many other things.
Does anyone not want this PR to get merged as-is?
