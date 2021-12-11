From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: separate assignment and export
Date: Sat, 11 Dec 2021 17:05:59 +0000
Message-ID: <150272.c991713856@nixpkgs.nixlore.dev>
In-Reply-To: <150272@nixpkgs.nixlore.dev>
References: <150272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150272#issuecomment-991713856
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah something like this seems to work, though whether it should be changed is still a question:

```
$  a="'single quotes'"' backslash \ "double quotes"'; echo "$a"; printf -v b %q "$a"; echo "$b"; eval "c=$b"; echo "$c"
'single quotes' backslash \ "double quotes"
\'single\ quotes\'\ backslash\ \\\ \"double\ quotes\"
'single quotes' backslash \ "double quotes"
```
