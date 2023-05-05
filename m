From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] protontricks: 1.7.0 -> 1.10.1
Date: Fri, 05 May 2023 18:03:07 +0000
Message-ID: <230159.c1536597279@nixpkgs.nixlore.dev>
In-Reply-To: <230159@nixpkgs.nixlore.dev>
References: <230159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230159#issuecomment-1536597279
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix:
```
[davidak@X230:~]$ protontricks 287450 directmusic
Traceback (most recent call last):
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/bin/.protontricks-wrapped", line 9, in <module>
    sys.exit(cli())
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/cli/main.py", line 28, in cli
    main(args)
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/cli/util.py", line 143, in wrapper
    return cli_func(self, *args, **kwargs)
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/cli/main.py", line 254, in main
    proton_app = find_proton_app(
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/steam.py", line 593, in find_proton_app
    tool_app = find_steam_compat_tool_app(
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/steam.py", line 506, in find_steam_compat_tool_app
    tool_appid = get_tool_appid(compat_tool_name, appinfo_path)
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/steam.py", line 387, in get_tool_appid
    vdf_sections = get_appinfo_sections(appinfo_path)
  File "/nix/store/d208irlx9xv47bkgpdfsvwadffsn848m-protontricks-1.7.0/lib/python3.10/site-packages/protontricks/steam.py", line 354, in get_appinfo_sections
    raise SyntaxError("Invalid file magic number")
SyntaxError: Invalid file magic number
```
It works with the updated package from unstable.
