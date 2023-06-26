From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel/common-config: support DFS radiations for ath(9|10)k drivers
Date: Mon, 26 Jun 2023 00:23:42 +0000
Message-ID: <239780.c1606355102@nixpkgs.nixlore.dev>
In-Reply-To: <239780@nixpkgs.nixlore.dev>
References: <239780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239780#issuecomment-1606355102
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This enables shady options because upstream and Atheros probably didn't fix the issue
and their idea of "certification" is quite extreme.

The new hostapd module won't enable dfs if you don't set the country code, so I think it's fair to say that misconfiguring this will require intent by the user. So I think this should be fine, there's no other way to enable that without forcing users to build their own kernel. What I'm wondering is where `ATH9K` and `ATH10K` get set, since a repository search doesn't bring them up, but they are required (can also be `m`) :
```
Trying to satisfy ATH10K_DFS_CERTIFIED=y...
note: you may want to set these symbols beforehand
   |
   | EXPERT "y"
   | CFG80211_CERTIFICATION_ONUS "y"
   | ATH10K "y"                                   <---------
   |
```
and
```
Trying to satisfy ATH9K_DFS_CERTIFIED=y...
note: you may want to set these symbols beforehand
   |
   | EXPERT "y"
   | CFG80211_CERTIFICATION_ONUS "y"
   | ATH9K "y"                                    <---------
   |
```
---

Also anecdotally, none of the 762 config file I have indexed locally (different versions of debian, gentoo, arch, kali) set this symbol, so it seems to be quite router specific. Still a good thing to have IMO.
```
> sqlite index.db 'SELECT value,count(value) from value where symbol_name = "CFG80211_CERTIFICATION_ONUS" group by value'
n|762
```
