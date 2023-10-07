From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: Enable mapserver
Date: Sat, 07 Oct 2023 16:40:35 +0000
Message-ID: <259303.c1751766019@nixpkgs.nixlore.dev>
In-Reply-To: <259303@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303#issuecomment-1751766019
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a good question, I am not sure. Maybe separate server output is good enough. What do you think ?

I suspect that a separate output is really the only viable option. From a cursory inspection of QGIS's build system, it doesn't appear to be possible to build the core library and then later (in a separate tree) link the desktop application/server against that library. Consequently, I think the only option is to build all three and then carefully separate them into separate outputs.

However, I'm not sure I feel confident enough in my knowledge of QGIS's internal structure to be able to safely do this.
