From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: manually activate dlm.service
Date: Sun, 27 Dec 2020 22:42:03 +0000
Message-ID: <107294.c751524481@nixpkgs.nixlore.dev>
In-Reply-To: <107294@nixpkgs.nixlore.dev>
References: <107294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107294#issuecomment-751524481
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. We had the udev rule before, but it was just a shell script checking if a card is connected (in addition to the udev rule already doing that ;-)), that then started `dlm.service`. Some of the binaries in that shell script weren't accessible, so it failed halfway.

I asked someone to verify this works with a displaylink docking station. Not precisely that commit, but that commit cherry-picked to 20.09.
