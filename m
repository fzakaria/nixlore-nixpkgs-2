From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: don't force SSE 4.2 on x86
Date: Tue, 22 Nov 2022 10:25:38 +0000
Message-ID: <202252.c1323434242@nixpkgs.nixlore.dev>
In-Reply-To: <202252@nixpkgs.nixlore.dev>
References: <202252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202252#issuecomment-1323434242
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about making this configurable instead assuming there is a real performance benefit from forcing SSE 4.2 on supported systems.

Right, thinking about this more, it seems the best way is to force SSE 4.2 on platforms where `stdenv.hostPlatform.sse4_2Support` is set with the possibility to override this setting.

Done in de6c1202d079b110412b5194997d15395ddf52f9
