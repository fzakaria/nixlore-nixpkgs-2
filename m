From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Improve caching for multiLayered docker builds
Date: Wed, 22 Jun 2022 09:13:13 +0000
Message-ID: <178497.c1162852776@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497#issuecomment-1162852776
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. My understanding is that it is only the Dockerfile where the next layer inherently depends on the layers before it. Once built, the layers of an image are stored and fetched independently and with full sharing by content hash. I suppose a difference in performance might arise, depending on the container runtime's storage implementation, but I expect such difference to be minute if at all measurable. Did you measure a difference, and when/where?
