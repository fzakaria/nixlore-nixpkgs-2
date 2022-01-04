From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 16:16:33 +0000
Message-ID: <153386.c1004945378@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1004945378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Going back to computed names also harms content-addressability, which given all the recent work on CAS is exactly what we _don't_ want.

But the content never changed, I don't have to recompute already correct FODs. fetchFromGitHub already unpacks the contents, so there's no source archive which influences the sha.  The sha changes in this PR are from incorrectly updated packages.

If I was influencing the contents, it would be a whole lot more than ~2 dozen sha updates:
```
[08:28:30] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ rg fetchFromGitHub | wc -l
19547
```
