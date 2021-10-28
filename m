From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Thu, 28 Oct 2021 13:32:05 +0000
Message-ID: <142577.c953848731@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-953848731
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that currently `msize` is capped at 500 KiB, so setting it to 100 MiB is not effective, at least not until [this patch series](https://www.spinics.net/lists/netdev/msg768039.html) is added to the kernel. The series also notes that QEMU currently can't handle `msize` values larger than 3 MiB, so setting it higher than that might be a bit risky. The safest option would probably be setting it to 500KiB, i.e. `512000` - that way, we don't get any nasty surprises when the cap is lifted.
