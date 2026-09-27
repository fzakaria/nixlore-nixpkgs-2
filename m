From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc <file> -o /dev/null` fails on aarch64-darwin
Date: Sun, 27 Sep 2026 05:15:22 +0000
Message-ID: <154203.c5852900961@nixpkgs.nixlore.dev>
In-Reply-To: <154203@nixpkgs.nixlore.dev>
References: <154203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154203#issuecomment-5852900961
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should have been fixed long ago:
```console
$ nix-shell -p stdenv --command 'cc -o /dev/null -x c <(echo "int main(void){ return 0; }"); echo $?'
0
```
