From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta has broken libxkbcommon dependency
Date: Tue, 27 Oct 2020 19:09:51 +0000
Message-ID: <101782.c717473876@nixpkgs.nixlore.dev>
In-Reply-To: <101782@nixpkgs.nixlore.dev>
References: <101782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101782#issuecomment-717473876
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's strange, especially since `libxkbcommon.so.0` appears twice in the output. I cannot reproduce this with 3088dcb148e8110aa6102e8c3a2c7ee5af1348f1 (`master`). Chrome 87.0.4280.27 launches successfully and the `ldd` output looks as expected:
```console
$ ldd /nix/store/1f3lnwc9ddbrlywdd9qlljx1gq52s504-google-chrome-beta-87.0.4280.27/share/google/chrome-beta/chrome | grep libxkbcommon
	libxkbcommon.so.0 => /nix/store/6hgr3wgfzyqqskr2h9nlz6lhwahvjpig-libxkbcommon-0.10.0/lib/libxkbcommon.so.0 (0x00007feaefcb8000)
```

Not sure what's causing the problem in your case.
