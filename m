From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] prometheus: 2.30.3 -> 2.33.3
Date: Sun, 20 Feb 2022 17:07:58 +0000
Message-ID: <156078.c1046280851@nixpkgs.nixlore.dev>
In-Reply-To: <156078@nixpkgs.nixlore.dev>
References: <156078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156078#issuecomment-1046280851
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's the problem... It's compiled directly into the Go binary, and not as some strings in `.text`, but as _generated Go code_, that goes through the optimizer, and I think a good chunk of it is gzipped as well, so there's no way we're pulling it back out (and yes, I tried).
