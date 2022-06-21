From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seahub fails to start
Date: Tue, 21 Jun 2022 04:18:07 +0000
Message-ID: <173825.c1161246508@nixpkgs.nixlore.dev>
In-Reply-To: <173825@nixpkgs.nixlore.dev>
References: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825#issuecomment-1161246508
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this and two similar problems with:
```
seahub = super.seahub.overrideAttrs(oa: {
      patchPhase = 
        ''
        substituteInPlace seahub/drafts/apps.py --replace drafts seahub.drafts
        substituteInPlace seahub/file_tags/apps.py --replace file_tags seahub.file_tags
        substituteInPlace seahub/related_files/apps.py --replace related_files seahub.related_files
        '';
    });
```

But now it fails with
```
ImportError: cannot import name 'six' from 'django.utils' (/nix/store/wxx4kljyh01an77j0zswh8kashr837bd-python3.9-django-3.2.13/lib/python3.9/site-packages/django/utils/__init__.py)
```

Seems the seafile package isn't particularly well-maintained, which is concerning (security-wise) for an internet-facing service.
