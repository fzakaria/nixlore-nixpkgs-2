From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 25 May 2021 23:41:51 +0000
Message-ID: <123426.c848340806@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-848340806
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a second look at `libredirect.c` and was able to follow along new additions to the module.  I had to squint a bit for `replace_string` but finally understood the reason behind the second looping level `matches[nn] += len_diff` (an optimization to use a single buffer).
```bash
$ nix-build -I nixpkgs=. -A libredirect
# Success here.
```
```bash
$ nix-build -I nixpkgs=. '<nixpkgs/nixos/tests/brscan5.nix>'
# Success here.
```
