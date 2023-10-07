From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smile: init at 2.8.1
Date: Sat, 07 Oct 2023 10:15:14 +0000
Message-ID: <235355.c1751673000@nixpkgs.nixlore.dev>
In-Reply-To: <235355@nixpkgs.nixlore.dev>
References: <235355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235355#issuecomment-1751673000
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Run result on gnome wayland.
>
> ```
> > ./smile 
> 
> (process:4127576): Gdk-WARNING **: 00:40:06.509: No such backend: *
> Traceback (most recent call last):
>   File "/nix/store/lv38n9bb0s5n2h2jvwv90f714ic52a39-smile-2.3.1/bin/.smile-wrapped", line 45, in <module>
>     from smile import main
>   File "/nix/store/lv38n9bb0s5n2h2jvwv90f714ic52a39-smile-2.3.1/share/smile/smile/main.py", line 9, in <module>
>     from .Picker import Picker
>   File "/nix/store/lv38n9bb0s5n2h2jvwv90f714ic52a39-smile-2.3.1/share/smile/smile/Picker.py", line 24, in <module>
>     from .components.CustomTagEntry import CustomTagEntry
>   File "/nix/store/lv38n9bb0s5n2h2jvwv90f714ic52a39-smile-2.3.1/share/smile/smile/components/CustomTagEntry.py", line 4, in <module>
>     from .CustomPopover import CustomPopover
>   File "/nix/store/lv38n9bb0s5n2h2jvwv90f714ic52a39-smile-2.3.1/share/smile/smile/components/CustomPopover.py", line 5, in <module>
>     gi.require_version('Adw', '1')
>   File "/nix/store/bybx4aya78qc5bw8yb94bsiayh3afmxx-python3.10-pygobject-3.44.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
>     raise ValueError('Namespace %s not available' % namespace)
> ValueError: Namespace Adw not available
> ```
>
> As the last review shows, missing dependencies. Add `libadwaita` into `buildInputs` could solve this.

Thanks for looking out. I just rebased this to recent revisions from master branch and updated it to 2.8.1. Please have a look again.
