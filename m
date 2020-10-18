From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: init at 1.3.1
Date: Sun, 18 Oct 2020 04:40:01 +0000
Message-ID: <100912.c711115725@nixpkgs.nixlore.dev>
In-Reply-To: <100912@nixpkgs.nixlore.dev>
References: <100912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100912#issuecomment-711115725
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar gave that a go, it builds if I exclude `wrapGApp "$file"`, but it still does not run.

With `wrapGApp` I get: `Builder called die: Cannot wrap '/nix/store/kckv4zfhzp9h1nyyklazdnz7a4xhjiaa-tangram-1.3.1/share/Tangram/re.sonny.Tangram.data.gresource' because it is not an executable file`.

When I leave `wrapGApp` out it builds, but I get this when I run it:
```
❯ result/bin/re.sonny.Tangram     
(.re.sonny.Tangram-wrapped:11449): Gjs-WARNING **: 21:37:56.568: JS ERROR: ImportError: No JS module 'main' found in search path
start@resource:///org/gnome/gjs/modules/script/package.js:206:5
@/nix/store/rhbnkf6swgqmx23nyqng6r39x4ykahjf-tangram-1.3.1/bin/.re.sonny.Tangram-wrapped:2:17

(.re.sonny.Tangram-wrapped:11449): Gjs-CRITICAL **: 21:37:56.568: Script /nix/store/rhbnkf6swgqmx23nyqng6r39x4ykahjf-tangram-1.3.1/bin/.re.sonny.Tangram-wrapped threw an exception
```
