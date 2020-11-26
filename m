From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 09:17:26 +0000
Message-ID: <104908.c734176243@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734176243
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'll look into wrapping. Is there a good way, so it doesn't interfere with the wrapping from `buildPythonApplication` and `wrapGAppsHook`?

Edit: So, what I'm planing to do is just add `wrapProgram "$out/bin/${pname}" --prefix PATH : ${lib.makeBinPath ([ p7zip lhasa mupdf ] ++ lib.optional (unrarSupport) unrar)}` to `postInstall` and taking the respective packages out of the `buildInputs`.

which results in wrapping all the things:
```
-r-xr-xr-x 2 root root 2.0K Jan  1  1970 .comicthump-wrapped
-r-xr-xr-x 2 root root 2.4K Jan  1  1970 .mcomix3-wrapped
-r-xr-xr-x 2 root root  391 Jan  1  1970 .mcomix3-wrapped_
-r-xr-xr-x 2 root root 3.1K Jan  1  1970 ..comicthump-wrapped-wrapped
-r-xr-xr-x 2 root root 2.0K Jan  1  1970 ..mcomix3-wrapped-wrapped
-r-xr-xr-x 2 root root 1.8K Jan  1  1970 ...mcomix3-wrapped-wrapped-wrapped
-r-xr-xr-x 2 root root 2.4K Jan  1  1970 comicthump
-r-xr-xr-x 2 root root 2.4K Jan  1  1970 mcomix3
```

Is that okay? @jtojnar
