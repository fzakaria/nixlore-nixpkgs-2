From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Sat, 09 Dec 2023 15:13:00 +0000
Message-ID: <256324.c1848436317@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1848436317
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick comment. There are two problems at play:
- We should avoid `throw` when possible, cf. e.g. https://github.com/NixOS/nixpkgs/issues/266475
- In the current state of `cudaPackages` (right after merging) the evaluation of the attribute list has some unorderly depenencies. This is also related to the infinite recursion-related workarounds in the code. These are being investigated. This was a major refactor and we expected to see some issues on master/unstable
