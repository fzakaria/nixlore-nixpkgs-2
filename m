From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minidlna: 1.3.0 -> 1.3.1
Date: Sun, 06 Mar 2022 12:34:34 +0000
Message-ID: <162992.c1059954884@nixpkgs.nixlore.dev>
In-Reply-To: <162992@nixpkgs.nixlore.dev>
References: <162992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162992#issuecomment-1059954884
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling that patch may have done it itself. It works by rejecting any request that has a `Host` header with any character not in the set `[.:0-9]`, i.e. an IPv4 address. And our curl requests will presumably use a `Host` header of either `localhost` or `server`.
