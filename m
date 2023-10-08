From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: 4.0.3 -> 4.0.4
Date: Sun, 08 Oct 2023 08:35:15 +0000
Message-ID: <259343.rc1349652303@nixpkgs.nixlore.dev>
In-Reply-To: <259343.rc1349559179@nixpkgs.nixlore.dev>
References: <259343@nixpkgs.nixlore.dev> <259343.rc1349559179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259343#discussion_r1349652303
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -67,6 +67,11 @@ python3Packages.buildPythonApplication rec {
>      runHook postCheck
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/soundconverter \
> +      --prefix PYTHONPATH : "$PYTHONPATH:$out/lib:"
> +  '';

You're right, it is fishy, as I'm not 100% I did it right. But if I remove it this happens:
```
~/work/nixpkgs soundconverter-4.0.4*
 > $(nix-build -A soundconverter .)/bin/soundconverter

** (gst-plugin-scanner:220943): CRITICAL **: 10:35:01.553: pygobject initialization failed

** (gst-plugin-scanner:220943): CRITICAL **: 10:35:01.568: pygobject initialization failed
Traceback (most recent call last):
  File "/nix/store/z4ddvskny2v2pq09i5v0gjlyga5qvk98-soundconverter-4.0.4/bin/..soundconverter-wrapped-wrapped", line 94, in <module>
    from soundconverter.interface.preferences import rates
ImportError: cannot import name 'rates' from 'soundconverter.interface.preferences' (/etc/profiles/per-user/jakubgs/lib/python3.10/site-packages/soundconverter/interface/preferences.py)
```
It tries to import the library from `4.0.3` installed in my profile, which is wrong.
Suggestions as to how to fix it in a kosher way?
