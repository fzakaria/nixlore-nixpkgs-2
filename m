From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Tue, 19 Oct 2021 07:57:21 +0000
Message-ID: <141991.c946458130@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-946458130
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't even know if this would help much as attacking the build daemon itself probably could lead to full compromise and attacking the daemon that writes to the store would probably also lead to a full compromise.

Well, if you split things, there is protocol handling daemon (exposed to untrusted input, needs version negotiation for upgrade path reasons, can do nothing on its own), store writing daemon (can in principle damage _preexisting_ paths, has quite restricted protocol and no longer needs version negotiation, sandboxed from network stuff and such), build spawning daemon (at least no more version negotiation, can only write temporary things and not alter the past, maybe hashing the entire input of build-spawning daemon could be done by yet another very simple daemon to exclude wrongly-building-critical-paths without changing hash).

You probably gain something by sufficient amount of work. But it's quite a lot of work.

>Maybe it would reduce the attack surface minimally but I don't really know. Also as you said it would increase the complexity.
>
>Actually I think this is a pretty hard problem as the attack surface seems comparably large.
