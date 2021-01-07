From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Thu, 07 Jan 2021 21:10:46 +0000
Message-ID: <97883.c756386489@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-756386489
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu have you tried **up**grading u-boot too?

I haven't looked at all, but maybe the regression was fixed for the next stable version?

If it wasn't, we'd need to investigate, first confirming whether it's 8GB specific or not.

As an additional thing to try (but not a fix), have you tried editing `config.txt` to set `total_mem` to something like 4096? It was a valid method to work around the CMA issues, and confirm issues. If setting `total_mem` to a lower value works, it would really help confirm it's related to the RAM amount and not to something else coincidental.
