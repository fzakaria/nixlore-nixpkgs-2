From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: init at 1.4.3
Date: Fri, 30 Oct 2020 14:44:15 +0000
Message-ID: <102155.r520736363@nixpkgs.nixlore.dev>
In-Reply-To: <102155@nixpkgs.nixlore.dev>
References: <102155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102155#pullrequestreview-520736363
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You don't need `lib` in the arguments
```diff
- { lib
- , stdenv
+ { stdenv
```
```diff
- meta = with lib; {
+ meta = with stdenv.lib; {
```
This makes it easier to add other maintainers later
```diff
- maintainers = [ maintainers.shamilton ];
+ maintainers = with maintainers; [ shamilton ];
```
