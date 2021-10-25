From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shells autoenable
Date: Mon, 25 Oct 2021 14:33:05 +0000
Message-ID: <142737.c950991644@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737#issuecomment-950991644
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well this is O(#users * #shell modules)
A solution that is O(#users * log(#shell modules)) would be to store a map (shell -> module option) and look up the module / option there (assuming that attribute set lookup scales with log). The downside of this approach is that there is this ad hoc piece of state somewhere (would probably go in users-groups.nix).
