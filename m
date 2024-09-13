From: "kieeps" <kieeps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Fri, 13 Sep 2024 18:09:44 +0000
Message-ID: <230623.c2349734939@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2349734939
X-GitHub-Login: kieeps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it was necessarily cancelled, I just don't have as much time to work on it currently. Main thing is to rebase the PR and get it updated for 4.9.0 which might mean a rewrite of the derivation based on feedback of current reviewers and if the build process has changed for Wazuh.

Tried to do a quick bump to 4.9.0 based on your branch.
changed  dependencyVersion to 30, added some new deps and updated some hashes ~~but it seems to fail on libpcre2 for some reason :/~~

Maby not... right after the libpcre2 it exits ./src so it's probably done?


  ```
CC       src/libpcre2_8_la-pcre2_study.lo
  CC       src/libpcre2_8_la-pcre2_substitute.lo
  CC       src/libpcre2_8_la-pcre2_substring.lo
  CC       src/libpcre2_8_la-pcre2_tables.lo
  CC       src/libpcre2_8_la-pcre2_ucd.lo
  CC       src/libpcre2_8_la-pcre2_valid_utf.lo
  CC       src/libpcre2_8_la-pcre2_xclass.lo
  CC       src/libpcre2_8_la-pcre2_chartables.lo
  CC       src/libpcre2_posix_la-pcre2posix.lo
  CCLD     libpcre2-8.la
  CCLD     libpcre2-posix.la
make[2]: Leaving directory '/build/x86_64-linux-src/src/external/libpcre2'
make[1]: Leaving directory '/build/x86_64-linux-src/src/external/libpcre2'
make: Leaving directory '/build/x86_64-linux-src/src'
```
I guess this suggests that if finished the make -c src deps atleast?

i'w just started messing around with nixpkgs so i'm not sure how to help out with the other suggestions you got in the PR, but i can try to figure out how to build 4.9.0 :)
