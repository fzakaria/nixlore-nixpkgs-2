From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: fix missing libxt pcl plugins
Date: Sat, 13 May 2023 11:14:42 +0000
Message-ID: <230587.c1546625058@nixpkgs.nixlore.dev>
In-Reply-To: <230587@nixpkgs.nixlore.dev>
References: <230587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230587#issuecomment-1546625058
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PCL plugins are missing the libxt dependency. If I start cloudcompare I can see in the console the following:

```
...
[13:10:37] 	Plugin found: M3C2 Distance (libQM3C2_PLUGIN.so)
[13:10:37] 	Plugin found: MPlane (libQMPLANE_PLUGIN.so)
[13:10:37] 	libQPCL_IO_PLUGIN.so does not seem to be a valid plugin	(Cannot load library /nix/store/b0v7np2adafp71xh91yvlblc4m9a4a1x-cloudcompare-2.12.4/lib/cloudcompare/plugins/libQPCL_IO_PLUGIN.so: (libXt.so.6: cannot open shared object file: No such file or directory))
[13:10:37] 	libQPCL_PLUGIN.so does not seem to be a valid plugin	(Cannot load library /nix/store/b0v7np2adafp71xh91yvlblc4m9a4a1x-cloudcompare-2.12.4/lib/cloudcompare/plugins/libQPCL_PLUGIN.so: (libXt.so.6: cannot open shared object file: No such file or directory))
[13:10:37] 	Plugin found: PDAL (libQPDAL_IO_PLUGIN.so)
...
```

This PR allow me to run cloudcompare including the PCL plugins. I'm running x86_64-linux nixos, I expect it works for you on ubuntu because it uses the system `libxt`?
