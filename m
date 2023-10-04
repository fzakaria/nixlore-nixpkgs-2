From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Wed, 04 Oct 2023 10:52:08 +0000
Message-ID: <247766.c1746627814@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1746627814
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, for some reason building and running the following program on this branch I got `Unable to initialize Clutter: Unable to initialize the Clutter backend: no available drivers found.`.
```c
#include <clutter/clutter.h>
int main (int argc, char *argv[])
{
  return (clutter_init (&argc, &argv) != CLUTTER_INIT_SUCCESS);
}

```
i.e. every apps that depends on clutter crashes for me with this reason. To make sure this is not caused by my weird laptop setup, can someone help test starting the above demo, or `gthumb` on this branch?

Edit: I feel like I will look into cogl's usage of ~~dlopen~~ g_module_open, and try the libproxy patch

Edit 2: I made ffc708fc36010a33c05c79208712c7c26964e3c9, this seems to work, will do some more testing tomorrow before I push here.
