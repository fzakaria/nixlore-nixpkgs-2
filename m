From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc tests are failing
Date: Mon, 20 Feb 2023 17:19:30 +0000
Message-ID: <192247.c1437342561@nixpkgs.nixlore.dev>
In-Reply-To: <192247@nixpkgs.nixlore.dev>
References: <192247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192247#issuecomment-1437342561
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion , @rapenne-s ,

The problem seems to be that the test gets stuck here:

```
machine.wait_for_text("foo.kdbx")
```

I'm not that experienced with running tests in NixOS, however I managed to run it interactively:

```
nix-build path/to/nixpkgs -A nixosTests.keepassxc.driverInteractive
```

In the prompt I run `test_script()`. This allowed me to see exactly what the test is doing. 

The test got stuck here:
![Screenshot from 2023-02-20 19-15-49](https://user-images.githubusercontent.com/21236836/220168436-511690e7-052f-43bf-8839-9babb5c9e082.png)

More specifically, it successfully displays the Open file screen but it seems unable to detect the `foo.kdbx` text inside the dialog.

**Update:**

Pushed a potential fix in https://github.com/NixOS/nixpkgs/pull/217000.

Manual running of the test seems fine, waiting for Ofborg.
