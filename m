From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Wed, 10 Feb 2021 00:35:39 +0000
Message-ID: <111802.c776344145@nixpkgs.nixlore.dev>
In-Reply-To: <111802@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#issuecomment-776344145
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to come up with anything really nice. Here is a brute force bash based path expansion that works
```
expandDone=""
expandRest="$stage2Init"

while [ -n "$expandRest" ]; do
  while [ "${expandRest//\/\//}" != "${expandRest}" ]; do
    expandRest=${expandRest//\/\//}
  done
  if [ "${expandRest#/}" != "$expandRest" ]; then
    expandDone=
    expandRest=${expandRest#/}
  else 
    expandNext=${expandRest%%/*}
    expandRest=${expandRest#$expandNext}
    expandRest=${expandRest#/}
    if expandActual=$(readlink "$targetRoot$expandDone/$expandNext"); then
      expandRest=$expandActual/$expandRest
    else
      expandDone=$expandDone/$expandNext 
    fi
  fi
done

if ! [ -e "$expandDone" ]; then
    echo "stage 2 init script ($stage2Init under $targetRoot) not found"
    fail
fi
```

Perhaps a more reasonable solution though would be to just print out a waning message that the init may be invalid and `switch_root` may fail. Then let the failure happen (if the init is actually indeed bad) when `switch_root` runs.
