From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pt2-clone and others hang
Date: Thu, 04 Nov 2021 13:19:05 +0000
Message-ID: <144613.c960909008@nixpkgs.nixlore.dev>
In-Reply-To: <144613@nixpkgs.nixlore.dev>
References: <144613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144613#issuecomment-960909008
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails because the command never exits and so `base64` never exit which causes the loop to hang forever. Any ideas @tfc @roberth? If not we can just revert my PR

A workaround could be adding yet another flag to `execute()` but that's not really nice
