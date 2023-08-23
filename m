From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-frog: 1.3.0 -> 1.4.1
Date: Wed, 23 Aug 2023 02:23:31 +0000
Message-ID: <250656.c1689163961@nixpkgs.nixlore.dev>
In-Reply-To: <250656@nixpkgs.nixlore.dev>
References: <250656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250656#issuecomment-1689163961
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting following error when trying to run
>
> ```
> Traceback (most recent call last):
>   File "/nix/store/sm3ncjvb2ymh350smql0dapi07p9x2m1-gnome-frog-1.4.1/bin/.frog-wrapped", line 60, in <module>
>     from frog import main
>   File "/nix/store/sm3ncjvb2ymh350smql0dapi07p9x2m1-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/__init__.py", line 7, in <module>
>     gi.require_version('Gst', '1.0')
>   File "/nix/store/n6pisyfk7fagfhlqml69f7i39l6s9fp9-python3.10-pygobject-3.44.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
>     raise ValueError('Namespace %s not available' % namespace)    
> ValueError: Namespace Gst not available
> ```
> Tried it in nixpkgs-review and in my native shell

I swear it's working before. I've rebuilt it and now I'm also encountering this error. Strange. Anyways, I fixed this by including GStreamer and now there's a new error.
```
Traceback (most recent call last):
  File "/nix/store/7b5sm04j0vvngyj8qblk8ppwd8nxmvlp-gnome-frog-1.4.1/bin/.frog-wrapped", line 60, in <module>
    from frog import main
  File "/nix/store/7b5sm04j0vvngyj8qblk8ppwd8nxmvlp-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/main.py", line 40, in <module>
    from frog.window import FrogWindow
  File "/nix/store/7b5sm04j0vvngyj8qblk8ppwd8nxmvlp-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/window.py", line 42, in <module>
    from frog.widgets.extracted_page import ExtractedPage
  File "/nix/store/7b5sm04j0vvngyj8qblk8ppwd8nxmvlp-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/widgets/extracted_page.py", line 33, in <module>
    from frog.services.tts import ttsservice, TTSService
  File "/nix/store/7b5sm04j0vvngyj8qblk8ppwd8nxmvlp-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/services/tts.py", line 71, in <module>
    ttsservice = TTSService()
  File "/nix/store/7b5sm04j0vvngyj8qblk8ppwd8nxmvlp-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/services/tts.py", line 23, in __init__
    Gst.init()
TypeError: init() missing 1 required positional argument: 'argv'
```
