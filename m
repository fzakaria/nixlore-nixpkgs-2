From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 13:08:21 +0000
Message-ID: <104908.c734288923@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734288923
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  dontWrapGApps = true;
  preFixup = ''
    makeWrapperArgs+=(
      "''${gappsWrapperArgs[@]}"
      "--prefix" "PATH" ":" "${lib.makeBinPath ([ p7zip lhasa mupdf ] ++ lib.optional (unrarSupport) unrar)}" 
    )
  '';
```
The `--prefix` part doesn't seem to work with the python wrapper. And when I set the attribute directly in the nix expression like so:

```
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath ([ p7zip lhasa mupdf ] ++ lib.optional (unrarSupport) unrar)}" ];
```

Then the arguments from `wrapGAppsHook` don't get passed anymore. Any pointers here?
