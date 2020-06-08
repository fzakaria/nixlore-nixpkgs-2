From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 9.8.0 -> 9.8.2
Date: Mon, 08 Jun 2020 09:15:58 +0000
Message-ID: <89710.c640479652@nixpkgs.nixlore.dev>
In-Reply-To: <89710@nixpkgs.nixlore.dev>
References: <89710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89710#issuecomment-640479652
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humm… I'm a bit worried about the tests being disabled. We won't spot breakages (in fact, this already regressed in 20.03), and should better have tests enabled by default.

Chromium takes hours to build, so enabling tests here (once we get them to work) seems to be a no-brainer. Also note it only took my machine ~2mins to fail :-)

The failures all seem to be due to the `check_ocrmypdf` pytest helper not finding tesseract. Error output on 20.03 looks similar.


As it just invokes `api.run_pipeline(options, api=True)`, this might be a real breakage - maybe we also just need to provide tesserract in $PATH before executing the tests, not sure.
