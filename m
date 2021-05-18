From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimalIso: remove ruby2.7
Date: Tue, 18 May 2021 12:22:38 +0000
Message-ID: <123502.c843125415@nixpkgs.nixlore.dev>
In-Reply-To: <123502@nixpkgs.nixlore.dev>
References: <123502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123502#issuecomment-843125415
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the git docs with the following command:
```
find result-new/ -type f -name '*.gz' | fzf --preview 'icdiff --cols 100 <(gzip --decompress --stdout {}) <(gzip --decompress --stdout $(echo {} | rg --replace result-old result-new))'
```
(Slightly hacky, but very effective)

There don't seem to be any significant differences really.
Just some differences in the handling of punctuation, and the date is generated in a different (IMO better, ISO8601) format. Haven't checked libndctl.

EDIT: wait, I have the diffs the wrong way around... So we're now _not_ using ISO8601. Not a huge deal still
