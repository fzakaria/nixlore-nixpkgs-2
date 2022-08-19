From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio.pkgs.gsm: 2016-08-25 -> 2021-05-05
Date: Fri, 19 Aug 2022 01:07:42 +0000
Message-ID: <182749.c1220128440@nixpkgs.nixlore.dev>
In-Reply-To: <182749@nixpkgs.nixlore.dev>
References: <182749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182749#issuecomment-1220128440
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @billewanick you can build and test it with `nix build --impure --expr 'let gr = (import ./. {}).pkgs.gnuradio3_8; in gr.override { extraPackages = [ gr.pkgs.gsm ]; }'`. It's a bit weird but should work then. Btw you need to cd to the update-gr-gsm nixpkgs or change the import to point to it.

Thanks for the info.
I've followed your steps, and run into a new error.
Here's everything I'm doing:
- cd into my copy of `nixpkgs`
- `nixpkgs-review pr 182749`
- `cd nixpkgs`
- `nix build --impure --expr 'let gr = (import ./. {}).pkgs.gnuradio3_8; in gr.override { extraPackages = [ gr.pkgs.gsm ]; }'`
- `./result/bin/grgsm_scanner`

The last few lines of error that appears is
```
...
  File "/nix/store/r769b1z6ng2w7l7j6zhjh2fs1xs16xm7-python3-3.10.6-env/lib/python3.10/site-packages/grgsm/device.py", line 24, in <module>
    import osmosdr
ModuleNotFoundError: No module named 'osmosdr'
```
I then try running `nix build --impure --expr 'let gr = (import ./. {}).pkgs.gnuradio3_8; in gr.override { extraPackages = [ gr.pkgs.gsm gr.pkgs.osmosdr ]; }'`, adding in osmosdr.
When then running `./result/bin/grgsm_scanner` I get a segmentation fault
```[1]    1211746 segmentation fault (core dumped)  ./result/bin/grgsm_scanner```
Any thoughts @iagocq?
