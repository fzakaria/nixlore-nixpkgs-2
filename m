From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonEmulatorHook: make error message agree with code
Date: Fri, 23 Jun 2023 09:00:35 +0000
Message-ID: <238484.c1603962704@nixpkgs.nixlore.dev>
In-Reply-To: <238484@nixpkgs.nixlore.dev>
References: <238484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238484#issuecomment-1603962704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this message is actually correct in a sense—that is the code you'd use at the call site and the hook (which goes in `nativeBuildInputs`) comes from the previous set.

Oh I see.  Yeah it could be confusing.

We probably shouldn't use the literal `stdenv` in situations like this where the error message will appear in a scope where `stdenv` is bound differently than the scope where the error string literal emanates from.

Suggested fix: https://github.com/NixOS/nixpkgs/pull/238654/files#r1239559837
