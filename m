From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Nightly is missing a library
Date: Mon, 22 Jun 2020 22:15:48 +0000
Message-ID: <91314.c647796379@nixpkgs.nixlore.dev>
In-Reply-To: <91314@nixpkgs.nixlore.dev>
References: <91314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91314#issuecomment-647796379
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a patch for this. This is definitely the issue, just need to find the right way to extend the RPATH. I have something replacing it with a path containing zlib, but that overwrites the existing `$ORIGIN/../lib`, which breaks it. I would like to verify what is setting `$ORIGIN/../lib` there but hardcoding it should provide an early fix
