From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter vendorHashes are nondeterministic
Date: Tue, 25 Apr 2023 05:26:04 +0000
Message-ID: <211606.c1521171576@nixpkgs.nixlore.dev>
In-Reply-To: <211606@nixpkgs.nixlore.dev>
References: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1521171576
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#201027 has improved determinism greatly.

- Git dependencies have their `.git` directories deleted and recreated outside the fixed-output derivation
- The `pubspec.lock` file does not get updated (which could happen if a new version of Dart changes the format)
- Unnecessary transitory files such as settings and caches are not included in the derivation output
