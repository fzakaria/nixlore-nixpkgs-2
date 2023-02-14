From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: limit build cores
Date: Tue, 14 Feb 2023 19:56:38 +0000
Message-ID: <216363.c1430298438@nixpkgs.nixlore.dev>
In-Reply-To: <216363@nixpkgs.nixlore.dev>
References: <216363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216363#issuecomment-1430298438
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, pushing this will significantly slow down the build people who do have enough cores and RAM, e.g. in particular on x86_64-linux Hydra.nixos.org.  I'm not saying that's a deal-breaker, but... I don't know.

I kind-of liked the load-limiting (`make -l`) in combination with zram, as filling the RAM would gradually increase CPU load and thus limit the make-parallelism, but I got "over-voted" and we don't have it anymore.
