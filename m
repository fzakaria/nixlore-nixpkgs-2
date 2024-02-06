From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: 4.0.3 -> 4.0.4
Date: Tue, 06 Feb 2024 18:46:38 +0000
Message-ID: <259343.rc1480394353@nixpkgs.nixlore.dev>
In-Reply-To: <259343.rc1475495667@nixpkgs.nixlore.dev>
References: <259343@nixpkgs.nixlore.dev> <259343.rc1475495667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259343#discussion_r1480394353
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -67,6 +67,10 @@ python3Packages.buildPythonApplication rec {
>      runHook postCheck
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/soundconverter --prefix PYTHONPATH : "$PYTHONPATH"

I see, thanks for explaining. But if I try to use this `makeWrapperArgs` method it does not work:
```
 > /nix/store/62h283p1bv87cp977q7y8sbg2cmds29q-soundconverter-4.0.4/bin/soundconverter 
/nix/store/62h283p1bv87cp977q7y8sbg2cmds29q-soundconverter-4.0.4/bin/..soundconverter-wrapped-wrapped:35: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
Traceback (most recent call last):
  File "/nix/store/62h283p1bv87cp977q7y8sbg2cmds29q-soundconverter-4.0.4/bin/..soundconverter-wrapped-wrapped", line 94, in <module>
    from soundconverter.interface.preferences import rates
ImportError: cannot import name 'rates' from 'soundconverter.interface.preferences' (/etc/profiles/per-user/jakubgs/lib/python3.11/site-packages/soundconverter/interface/preferences.py)
```
Not sure what's the correct way to fix this if I can't wrap it.
