From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Thu, 19 Jan 2023 16:45:27 +0000
Message-ID: <211603.c1397286232@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1397286232
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because that's implicit behaviour.

Also, it is quite hard to get right. If the fish package gets overridden by a user, that mechanism would fail (most likely) and that would mean that nixpkgs behaves differently suddenly although you would expect it to behave equally.

It is way less error prone to require that extra configuration line instead of doing something that only works half the time, IMO.
