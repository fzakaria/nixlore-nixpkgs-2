From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph build broken in unstable
Date: Fri, 20 Nov 2020 14:25:50 +0000
Message-ID: <104047.c731200701@nixpkgs.nixlore.dev>
In-Reply-To: <104047@nixpkgs.nixlore.dev>
References: <104047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104047#issuecomment-731200701
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to worry about spaces in path names? 

I'm trying a ceph build with

            for pycachePath in "${constructedPath}"/__pycache__/__init__*; do
                echo "Removing $pycachePath"
                rm "$pycachePath"
            done

to see if that's the only remaining problem. Even only building `ceph`, it still has a lot of dependencies to rebuild, so I have no idea how long to expect it to take. My earlier attempts to git bisect were somewhat confounded by other build errors, which may or may not have been resolved already.

Actually, upon closer inspection, I suspect that's not going to make a difference:

```
ivan@tobati:~$ ls /nix/store/{s2hbnqf6ha2ynpkjxhp26m0ds3bimf06-python3.8-jaraco.functools-3.0.1,vpgacm1mhm9dwmdl9ixbcmhfj6g7dmgi-python3.8-jaraco.collections-3.0.0}/lib/python3.8/site-packages/jaraco/__pycache__/__init__* 
/nix/store/s2hbnqf6ha2ynpkjxhp26m0ds3bimf06-python3.8-jaraco.functools-3.0.1/lib/python3.8/site-packages/jaraco/__pycache__/__init__.cpython-38.pyc
/nix/store/vpgacm1mhm9dwmdl9ixbcmhfj6g7dmgi-python3.8-jaraco.collections-3.0.0/lib/python3.8/site-packages/jaraco/__pycache__/__init__.cpython-38.pyc
```

The for loop in `pythonNamespacesHook` should only make a difference if that glob expands to more than one file, right?

FWIW, there are other python packages that do seem affected by that bug. This finds quite a few paths for me:

    find /nix/store/ -name __pycache__ | while read d; do echo $d/__init__* | grep -q ' ' && echo $d/__init__*; done
