From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 12 Apr 2023 20:09:45 +0000
Message-ID: <225191.c1505861382@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1505861382
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the old GNAT 6 setup was used, it never was able to fully bootstrap for me. It always broke when it tried to bootstrap GCC 8/9. From what I understood from the mess, it went something like: gnatboot -> gnat6 -> gnat8 -> gnat9 -> gnat10 -> gnat11 -> gnat12 -> gnat13. My fix for this significantly reduced the convoluted mess of that process, though I now see that it broke things. Gnatboot was gnat 4, specifically from Gentoo. Is there a way we can do this without creating a combinatorial explosion?
