From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Communication error with the JACK server
Date: Tue, 11 Apr 2023 10:31:00 +0000
Message-ID: <220890.c1503079909@nixpkgs.nixlore.dev>
In-Reply-To: <220890@nixpkgs.nixlore.dev>
References: <220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-1503079909
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, Cardinal works with real jack but I get the same error with pipewire.
The workaround by @ThibaultLemaire doesn't work for me, neither in zsh nor bash:
```
zsh: no matches found: (cat (which Cardinal) | grep exec | awk {print } | tr -d ")
bash: syntax error near unexpected token `cat'
```

This function works for me, both in bash and zsh:

```bash
function unwrap { "$(dirname $(realpath "$(which $1)"))/.$1-wrapped"; }
```
Use it by running: ``unwrap Cardinal``.
