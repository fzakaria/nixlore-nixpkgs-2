From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 21 May 2021 19:09:30 +0000
Message-ID: <123279.c846186359@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279#issuecomment-846186359
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to resolve my VM issue and do some further testing. (Apparently, I have to run qemu with `-display none` on macOS to get consistent scheduling or something. Probably the difference between a GUI application and background task.)

Curiously, I got two different results on Linux:
 - On `master`, cherry-picking d01a4e3 and 76c5849 makes a build of `phpExtensions.dom` fail with the same error we're seeing on Hydra.
 - On `master`, just overriding the libxml2 input of `phpExtensions.dom` with the changes from d01a4e3 does **not** fail.
