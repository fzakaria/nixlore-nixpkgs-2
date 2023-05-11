From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: 2.2.2 -> 3.0.1
Date: Thu, 11 May 2023 14:16:50 +0000
Message-ID: <231301.c1544067207@nixpkgs.nixlore.dev>
In-Reply-To: <231301@nixpkgs.nixlore.dev>
References: <231301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231301#issuecomment-1544067207
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds successfully with `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`, but i got this error while running the package
```python
Nerd Fonts Patcher v3.0.0 (4.1.1) (ff 20230101)
Traceback (most recent call last):
  File "/nix/store/8zxmwbjkbb4s5f217ll4lkql0pw7zn5z-nerd-font-patcher-3.0.0/bin/.nerd-font-patcher-wrapped", line 1996, in <module>
    main()
  File "/nix/store/8zxmwbjkbb4s5f217ll4lkql0pw7zn5z-nerd-font-patcher-3.0.0/bin/.nerd-font-patcher-wrapped", line 1951, in main
    args = setup_arguments()
  File "/nix/store/8zxmwbjkbb4s5f217ll4lkql0pw7zn5z-nerd-font-patcher-3.0.0/bin/.nerd-font-patcher-wrapped", line 1859, in setup_arguments
    logger.critical("FontnameParser module missing (bin/scripts/name_parser/Fontname*), specify --makegroups 0")
NameError: name 'logger' is not defined
```
Which i assume is wrong, as the python file does have `import logging` line.

I assume that this happens because I only ran `nix-build`, but if I git clone and run the script manually it does not give this error.

I suspect this wont happen if i install it in shell or on system.

Please do check and suggest me if there is something wrong, or for changes to be made!
