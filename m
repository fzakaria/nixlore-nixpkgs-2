From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.1 -> 5.2, readline: 8.1 -> 8.2
Date: Thu, 29 Dec 2022 22:04:24 +0000
Message-ID: <207083.c1367607111@nixpkgs.nixlore.dev>
In-Reply-To: <207083@nixpkgs.nixlore.dev>
References: <207083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207083#issuecomment-1367607111
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims commit 50adabdd60d590c951824974356a9ccb9bb73ffc `readline: 8.1 -> 8.2` broke `gdb`:

```
../../gdb/completer.c: In function 'char* gdb_completion_word_break_characters_throw()':
../../gdb/completer.c:2014:10: error: invalid conversion from 'const char*' to 'char*' [-fpermissive]
 2014 |   return rl_completer_word_break_characters;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |          |
      |          const char*
```
