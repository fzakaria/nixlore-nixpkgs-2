From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 23 Jul 2020 17:06:23 +0000
Message-ID: <89572.r454331886@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#pullrequestreview-454331886
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't comment on the unbound specific part because I'm not familiar with the program.
The module looks good to me. The only suggestion I have is to replace the `abort` call in the `toConf` with a `throw` and give a more friendly error: I would mention the source of the error (`services.unbound.settings`) and show the value with `traceSeq`. Technically that case should never be evaluated, but I've seen plenty of "this should never happen" happenning.
