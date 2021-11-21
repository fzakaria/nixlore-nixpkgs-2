From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: provide wrapper with firefoxLibName
Date: Sun, 21 Nov 2021 18:43:35 +0000
Message-ID: <121596.c974871410@nixpkgs.nixlore.dev>
In-Reply-To: <121596@nixpkgs.nixlore.dev>
References: <121596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121596#issuecomment-974871410
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR affect thunderbird?

It mostly just tweaks the defaults of the wrapper, so doesn't really change anything:
- `thunderbird` sets `libName` explicitly, so overrides / is unrelated to what most of this PR does.
    - the `ln` to `cp` change is applied to thunderbird as well, though doesn't affect it negatively (and may even fix the same bug as firefox wrapper had; though I haven't tried to configure thunderbird using the wrapper so can't confirm that)
- `thunderbird-bin` doesn't seem to use `wrapFirefox` at all
