From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sat, 17 Sep 2022 22:41:26 +0000
Message-ID: <108984.c1250150928@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1250150928
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there is another issue for `qemu` VMs on macOS: the default DNS server (`10.0.2.3`) created by `qemu` as part of user-mode networking (SLiRP) does not work.  See:

https://github.com/utmapp/UTM/issues/2353

You have to override it with the IP address of a working DNS server (e.g. `networking.nameServers = [ "8.8.8.8" ];`) in order for DNS to work on the guest VM.
