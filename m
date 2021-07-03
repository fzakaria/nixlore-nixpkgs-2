From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build after python3Packages updates
Date: Sat, 03 Jul 2021 15:35:25 +0000
Message-ID: <129137.c873425033@nixpkgs.nixlore.dev>
In-Reply-To: <129137@nixpkgs.nixlore.dev>
References: <129137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129137#issuecomment-873425033
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FIXME:
> 
> ```
> Found duplicated packages in closure for dependency 'six':
>   six 1.16.0 (/nix/store/zn4haxpv5j9ilccvw7vxxwbfb84vhl5i-python3.8-six-1.16.0/lib/python3.8/site-packages)
>   six 1.15.0 (/nix/store/8nkfc88xal8g91hfjsxq93b6pfydq2d7-python3.8-six-1.15.0/lib/python3.8/site-packages)
> ```

That's due to `pytestCheckHook` but I'm still a little surprised and we definitely have to fix it:
```
└───/: ….6.1.drv",["out"]),("/nix/store/67qnwj9dpdvx1jc4zs92sc8m4a0fzsic-python3.8-Jinja2-2.11.3.drv",["…
    → /nix/store/67qnwj9dpdvx1jc4zs92sc8m4a0fzsic-python3.8-Jinja2-2.11.3.drv
    └───/: ….1.1.drv",["out"]),("/nix/store/66xkmk372gdm9dd4wgyw2im071gbgmgb-pytest-check-hook.drv",["out"])…
        → /nix/store/66xkmk372gdm9dd4wgyw2im071gbgmgb-pytest-check-hook.drv
        └───/: …eck-hook","","")],[("/nix/store/i3k3yv8i3cn2yy99y2w4kj9ahcg2vf44-python3.8-pytest-6.2.4.drv",["o…
            → /nix/store/i3k3yv8i3cn2yy99y2w4kj9ahcg2vf44-python3.8-pytest-6.2.4.drv
            └───/: …st-6.2.4","","")],[("/nix/store/5yix4gkql42kxy73pa5sa0y6zc5wvas1-python3.8-six-1.16.0.drv",["out…
                → /nix/store/5yix4gkql42kxy73pa5sa0y6zc5wvas1-python3.8-six-1.16.0.drv
```

Does overriding a package set not work when that package set inherits an attribute?
