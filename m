From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sun, 31 Jul 2022 21:03:07 +0000
Message-ID: <177733.c1200499837@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1200499837
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use a wrapper function for now, based on the above commit by @calbrecht.

```
preHook = ''
  realBorg="$(${pkgs.which}/bin/which borg)"

  borg(){
    returnCode=0
    "$realBorg" "$@" || returnCode=$?

    if [[ $returnCode -eq 1 ]]; then
      return 0
    else
      return $returnCode
    fi
  }
'';

```
