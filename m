From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Allow `preStart` definitions
Date: Wed, 11 Dec 2024 13:39:27 +0000
Message-ID: <222763.c2536019981@nixpkgs.nixlore.dev>
In-Reply-To: <222763@nixpkgs.nixlore.dev>
References: <222763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222763#issuecomment-2536019981
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The definition of `ExecStartPre` used for redis is non-composable, and
causes issues if a module tries to define `redis.preStart` (despite the
fact that these definitions can be compatible.)

Is this still true? AFAIR, at some point NixOS started automatically coercing multiple ExecStartPre definitions into a list, making this patch unneeded. Or is the mkBefore part important?
