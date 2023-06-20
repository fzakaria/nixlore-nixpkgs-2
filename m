From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway test flaky, blocks channel updates
Date: Tue, 20 Jun 2023 21:31:13 +0000
Message-ID: <238642.c1599591418@nixpkgs.nixlore.dev>
In-Reply-To: <238642@nixpkgs.nixlore.dev>
References: <238642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238642#issuecomment-1599591418
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scrolling throug hydra logs it's been flaky before too though

Where do you see this? Looking through https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.sway.x86_64-linux/all I only see successful builds (apart from the cancelled builds and dependency failures). I also don't remember it ever failing when working on it. So this definitely seems to be a regression from staging-next (either it just causes issues with (some of) the OCR tests or it can even affect users - in which case it would be very good that the test is failing). Unfortunately I don't really have time to look into it right now (maybe Thursday or Saturday). It could be due to a font rendering regression.

> ocr timing out because it gets only one shot at finding the gpg prompt (and if that fails, loops forever on the empty desktop)

Hm, that's strange - the GnuPG pinentry-gnome3 passphrase prompt shouldn't disappear automatically / after a short timeout (if that's the case than we definitely need to change that part).
