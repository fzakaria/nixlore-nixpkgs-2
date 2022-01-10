From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensbi: init at 1.0
Date: Mon, 10 Jan 2022 15:00:30 +0000
Message-ID: <154241.r847928498@nixpkgs.nixlore.dev>
In-Reply-To: <154241@nixpkgs.nixlore.dev>
References: <154241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154241#pullrequestreview-847928498
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While experimenting with OpenSBI I had to set additional variables to be able to embed a DT and payload. I suggest we expose these as parameters, see:

https://github.com/ius/jh7100/blob/master/opensbi.nix#L27-L31

Also, I suggest adding at least `dontStrip = true` to prevent ELF output losing debug symbols. I guess the sole reason they're being installed is for debug purposes..

I also have `dontPatchELF` in my expression, even though it doesn't seem to patch anything right now (I'm building cross though).
