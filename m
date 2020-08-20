From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Thu, 20 Aug 2020 06:36:55 +0000
Message-ID: <95808.c677303811@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-677303811
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libraries gets reused and **that** is what causes the breakage, I believe.  If you compile against some glibc version, you can run against any higher one &ndash; there's an insane level of compatibility in there &ndash; but not the other way around.  IIRC some libGLs also use other libraries like libstdc++ and even some libwayland-*.

Well, better look at older threads like https://github.com/NixOS/nixpkgs/issues/31189
