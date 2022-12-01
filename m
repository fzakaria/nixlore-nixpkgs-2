From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: add support for aarch64
Date: Thu, 01 Dec 2022 18:50:34 +0000
Message-ID: <202798.c1334200621@nixpkgs.nixlore.dev>
In-Reply-To: <202798@nixpkgs.nixlore.dev>
References: <202798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202798#issuecomment-1334200621
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @zaninime,

does this actually build on an aarch64-system of yours? I get the `unsupported architecture` error on an aarch64 NixOS VM.
It seems the `arch` block in line 3 is missing an entry for `aarch64`.

I also did have a version of this change laying around for some time, but didn't get around to submit it as PR: https://github.com/NixOS/nixpkgs/compare/master...pmenke-de:nixpkgs:soapysdr_aarch64?expand=1
I just rebased it onto the current master and it installed and worked fine in the aforementioned VM.
Your approach looks quite similar - which I take as a good sign -. I'm actually not sure, why the libusb dependency was needed to build on aarch64, when it worked without it on x64. Do you know more about that? I also have no idea about the difference between `libusb1` and `libusb` :'-)
