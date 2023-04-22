From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: odoo
Date: Sat, 22 Apr 2023 11:21:43 +0000
Message-ID: <227549.c1518609251@nixpkgs.nixlore.dev>
In-Reply-To: <227549@nixpkgs.nixlore.dev>
References: <227549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227549#issuecomment-1518609251
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luochen1990 
I remember doing things a bit manually when setting it up. Maybe I screwed something up in the module, but I can't recall how I set up odoo, since that was years ago.

One thing you can try is in postgres `ALTER USER odoo WITH SUPERUSER; DROP DATABASE odoo;` and then just create the odoo database via webinterface, later remove superusers.

I'm not sure how others have set up their odoo, maybe someone else can comment here.

---

Test failure seems to be a broken test (usually it was just some silenced warning that was added in a newer python version). So something is really broken this time. The package might build, but it might not work as it should.

If you want to update it, you can try cloning nixpkgs and running the update script: 

```
nix-shell maintainers/scripts/update.nix --argstr package odoo
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/finance/odoo/default.nix (this is the package file)

And then nix-shell -p odoo to test

But you might need to update the python modules aswell, that might be too complicated if you've never done packaging.
