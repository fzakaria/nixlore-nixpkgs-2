From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-05-04
Date: Fri, 06 May 2022 17:22:43 +0000
Message-ID: <171497.c1119832996@nixpkgs.nixlore.dev>
In-Reply-To: <171497@nixpkgs.nixlore.dev>
References: <171497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171497#issuecomment-1119832996
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No surprise, this is related to https://github.com/NixOS/nixpkgs/pull/164163.

The culprit seems to be this part of the firefox wrapper:
https://github.com/NixOS/nixpkgs/blob/384d446910801ac29070cac4765761caba15fcd0/pkgs/applications/networking/browsers/firefox/wrapper.nix#L216-L219

It rewrites
```
/nix/store/1qg729mv21pk0i7hylx4qczirdfybv8d-firefox-release-bin-unwrapped-100.0
```
to
```
/nix/store/gyybbi7d2jwr23f673ascrmq6c5wh2yy-firefox-bin-100.0in-unwrapped-100.0
```
instead of
```
/nix/store/gyybbi7d2jwr23f673ascrmq6c5wh2yy-firefox-bin-100.0
```
in the gapps wrapper, ~which looks like a bug in `replace-literal` (at least this behaviour is not documented and I don't see how to make it do the right thing).~
