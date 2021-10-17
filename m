From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flakes devShells recently broke with weird error
Date: Sun, 17 Oct 2021 02:01:56 +0000
Message-ID: <138157.c945035534@nixpkgs.nixlore.dev>
In-Reply-To: <138157@nixpkgs.nixlore.dev>
References: <138157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138157#issuecomment-945035534
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reappeared for me recently, after waiting several weeks for the fix to bubble through `staging-next`, it was finally gone - but now it's back:
```
$ nix develop
error: [json.exception.parse_error.101] parse error at line 55, column 178: syntax error while parsing value - invalid string: ill-formed UTF-8 byte; last read: '" \n    local fn=\"$1\";\n    local fd;\n    local magic;\n    exec {fd}< \"$fn\";\n    read -r -n 4 -u \"$fd\" magic;\n    exec {fd}>&-;\n    if [[ \"$magic\" = '�'
```
