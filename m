From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Tue, 08 Aug 2023 17:02:00 +0000
Message-ID: <231989.c1669989655@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1669989655
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> /nix/store/gs91spjm51rah57d6hjb0fwzfhyi6p3s-python3.11-gpib_ctypes-0.3.0/lib/python3.11/site-packages/gpib_ctypes/gpib/gpib.py:54: UserWarning: GPIB library not found. Please manually load it using _load_lib(filename). All GPIB functions will raise OSError until the library is manually loaded.
> ```
> 
> when trying to import it throws this error, I guess you need a extra build input?

Got the same warning before. The postFixup part should be able to resolve this though. It seems the library is required to be manually loaded on the user side.

Edit: PR build with updated script with `postPatch`
