From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 10:48:54 +0000
Message-ID: <162063.c1054127376@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1054127376
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's there ever a situation where order is important in these configuration files?

only for "top level" configuration options, which only apply for blocks after them.
So with the current configuration generation (all settings go first), or previous one (all went last) then order doesn't matter as far as I understand... It would matter if we could order the top level settings to generate something like
```
/files {
  daily
}
dateext
/other_files {
  daily
}
```
then only "/other_files" would be affected by dateext.

As things stand, we cannot write the "dateext" line from configuration, so not much can be done with the priority...
