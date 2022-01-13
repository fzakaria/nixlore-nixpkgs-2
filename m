From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Thu, 13 Jan 2022 04:25:24 +0000
Message-ID: <148479.c1011785288@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1011785288
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the Rack source code and it seems the one line where the `zenity`  executable filename is defined isn't in the Rack source code itself but in a submodule https://github.com/AndrewBelt/osdialog.git , in the C source file `osdialog_zenity.c`:

```c
static const char zenityBin[] = "zenity";
```

So I think that's what needs patching specifically.

Edited to add: I found that to get this working I also had to update the git ref + checksum for `osdialog`. I think it's maintained by the lead developer of Rack and was updated for zenity support concurrent with the 2.0.4 release of Rack.
