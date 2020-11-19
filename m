From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph build broken in unstable
Date: Thu, 19 Nov 2020 23:55:32 +0000
Message-ID: <104047.c730710959@nixpkgs.nixlore.dev>
In-Reply-To: <104047@nixpkgs.nixlore.dev>
References: <104047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104047#issuecomment-730710959
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually ran into this on the `python-unstable` branch. Unfortunately `pythonNamespacesHook` is somewhat broken, in that will not expand:

path is set with `pycachePath=${constructedPath}/__pycache__/__init__*` but, it will never expand to anything when called `if [ -f "$pycachePath" ]`. So currently, it's only going to remove the `__init__.py`, but not the related `__pycache__` files.

really, I should be doing:
```
  for pycacheFile in ${constructedPath}/__pycache__/__init__*; do
    echo "removing $pycacheFile"
    rm "$pycacheFille"
  done
```
instead of 
```
      if [ -f "$pycachePath" ]; then
             echo "Removing $pycachePath"
             rm "$pycachePath"
      fi
```

This probably wasn't caught with the azure packages, because almost all of them don't have tests, so they aren't generating `__pycache__`
