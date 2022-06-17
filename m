From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Fri, 17 Jun 2022 12:10:46 +0000
Message-ID: <177572.c1158809002@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1158809002
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you try adding `tesseract4` to `buildInputs` and see if that works?
It looks like `reorient.cpp` calls out to `tesseract` and expects to have it in `path`, so probably falls back to `ocr-engine-getrotate`?
