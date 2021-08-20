From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Fri, 20 Aug 2021 13:41:44 +0000
Message-ID: <134921.c902701455@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#issuecomment-902701455
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tangentially, I resorted to `fetchgit` since `fetchFromGitHub` seemingly fails to fetch the minivorbis submodule, even with `fetchSubmodules = true`. Could somebody reproduce or investigate this?

I can't reproduce this. I tested with this:
```nix
(import <nixpkgs> {}).fetchFromGitHub {
  owner = "jpochyla";
  repo = "psst";
  rev = "318e069ca85d0f58358d9bc8d879ecdd4d4ec0ea";
  sha256 = "0i18i4d1l0vkzz21jwfxhshp3p0w5q8q1dlxlf39b0jjxsgx78qk";
  fetchSubmodules = true;
}
```
