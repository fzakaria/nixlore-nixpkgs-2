From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cozy: remove
Date: Fri, 14 Jan 2022 08:16:00 +0000
Message-ID: <154903.c1012902845@nixpkgs.nixlore.dev>
In-Reply-To: <154903@nixpkgs.nixlore.dev>
References: <154903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154903#issuecomment-1012902845
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps moving it and updating python-aliases.nix to mentioned that it was moved instead? (If it being in `python*Packages` is the issue here)
> 
> Go ahead and do that.
> 
> > Also, why is it bad that it's not on PyPI? I don't understand that argument
> 
> Because `python3Packages.cozy` is supposed to be https://pypi.org/project/Cozy/

I'm fairly new to nixpkgs packaging and the process, so please excuse my ignorance if this doesn't make sense.

Your argument seems to be that it doesn't match what's on PyPI and that means that it's better to remove it completely than to keep it in the wrong place. I disagree with that. If you don't want to move it yourself, then not touching it is better than removing it, imo.

Also, I still don't understand why it's "supposed to be" whatever's on PyPI, is that something that is documented somewhere? I'm guessing that there are multiple python packages not on PyPI, but packaged in nixpkgs. Is the problem that a package with the same name exists in PyPI? Then perhaps, there's a slight risk of confusion if the package on PyPI was an actual library someone wanted to install. This one contains a single file, with a single function, so I don't think we need to bother.

```
def checkPalindrome(v):
    if not isinstance(v,int) and not isinstance(v,str):
        raise  TypeError("传入的参数只能是整数或字符串")
    v1 = str(v)
    return v1 == v1[::-1]
```
