From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission on macOS fails with dyld: Library not loaded: libnatpmp.1.dylib
Date: Tue, 22 Mar 2022 11:15:47 +0000
Message-ID: <164240.c1075042548@nixpkgs.nixlore.dev>
In-Reply-To: <164240@nixpkgs.nixlore.dev>
References: <164240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164240#issuecomment-1075042548
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej You are listed as the maintainer of libnatpmp.  Can you take a look at this? Great if yes! 
So, the problem is that libnatpmp is not built correctly on MacOS, the paths in they .dyld are not "nixified", and this fixes that.  The symptom is that some clients of libnatpmp like transmission-cli fail, but the problem should be fixed in libnatpmp.
