From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and Thinderbird misuse `config`
Date: Sat, 03 Apr 2021 14:39:29 +0000
Message-ID: <117983.c812874274@nixpkgs.nixlore.dev>
In-Reply-To: <117983@nixpkgs.nixlore.dev>
References: <117983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117983#issuecomment-812874274
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[del]
Solution sketch:

- Take a parameter `locale`, defaults to null.
- If the parameter is null, try the followings in order:
  1. `config.i18n.defaultLocale`
  2. `config.i18n.defaultLocale` without modifier
  3. `config.i18n.defaultLocale` without modifier or codeset
  4. `config.i18n.defaultLocale` without modifier, codeset, or territory
  5. "en-US"

https://www.gnu.org/software/libc/manual/html_node/Locale-Names.html
[/del]
