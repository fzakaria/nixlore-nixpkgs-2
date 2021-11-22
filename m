From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.5.2 -> 2.5.3
Date: Mon, 22 Nov 2021 06:49:20 +0000
Message-ID: <143415.r812134062@nixpkgs.nixlore.dev>
In-Reply-To: <143415@nixpkgs.nixlore.dev>
References: <143415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143415#pullrequestreview-812134062
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
### Changes
- New tests to verify add/del of IPv4/IPv6 routes in kernel MFC

### Fixes
- Fix #166: build warning with gcc 10.2.1: "comparison is always true
  due to limited range of data type"
- Fix build warning with `--disable-mrdisc` configure option
- Fix #167: cannot remove routes added with `smcroutectl add`,
  only affects add/del at runtime with smcroutectl, not .conf reload
- Fix #168: build problem on Debian/kFreeBSD, used wrong queue.h
```

By eyeball, the upstream diff and the build result seems good. If anyone find this PR introduces regressions, feel free to revert this or bump this to a later version (if any).

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
