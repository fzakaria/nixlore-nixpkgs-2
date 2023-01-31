From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Tue, 31 Jan 2023 01:17:53 +0000
Message-ID: <149692.c1409604806@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1409604806
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress building cctools-apple on aarch64-darwin, but I ran into some issues.

* The build on aarch64-darwin is pulling in ncurses from nixpkgs, which conflicts with the headers in the SDK;
* `ld64` needs `dlyd` and `CommonCrypto` added as `buildInputs`;
* `ld64` also requires several items that are only available in the source SDK in nixpkgs: `CrashReporterClient.h` and `corecrypto`.
