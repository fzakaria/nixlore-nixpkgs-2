From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.43 -> 0.3.45
Date: Thu, 03 Feb 2022 17:33:33 +0000
Message-ID: <157039.c1029231386@nixpkgs.nixlore.dev>
In-Reply-To: <157039@nixpkgs.nixlore.dev>
References: <157039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157039#issuecomment-1029231386
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the error specifically claims the cycle is between the `jack` and `lib` outputs but 
```
grep -r $lib $jack
grep -r $jack $lib
```
only mentions that `$jack/lib/libjack.so` and `$jack/lib/libjackserver.so` depend on `$lib/lib/libpipewire.so` but that's only one direction, no mentions of anything the other way around.

I'm not sure why libcanberra would be related? It is only used in the x11 module and has no explicit dependency on pipewire.
