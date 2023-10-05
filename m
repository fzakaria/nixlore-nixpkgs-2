From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 20:01:12 +0000
Message-ID: <259039.r1660602188@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#pullrequestreview-1660602188
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall LGTM, one small change I'd like to see addressed before this is merged, and two nits that I put in there as FYI but feel free to address them too :)

I think the general approach of reducing the attack surface as much as possible for the wrappers is good. We trade off some risk due to possible glibc/musl mismatched expectations, and due to possibly having less strong exploit mitigations in musl (I haven't verified that claim). But I think the tradeoff is still in the favor of static linking + musl.
